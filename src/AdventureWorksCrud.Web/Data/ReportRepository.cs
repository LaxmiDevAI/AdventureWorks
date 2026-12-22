using AdventureWorksCrud.Web.Models;
using Npgsql;
using NpgsqlTypes;

namespace AdventureWorksCrud.Web.Data;

/// <summary>
/// Read only reports with plain ADO.NET (Npgsql) against the AWS Transform schema
/// (lowercase adventureworks2022_* names), including a call to a procedure that returns a refcursor.
/// </summary>
public sealed class ReportRepository
{
    private const string ResultCursorName = "managers_cursor";

    private readonly string _connectionString;

    public ReportRepository(IConfiguration configuration)
    {
        _connectionString = ConnectionStringFactory.Build(configuration);
    }

    public async Task<IReadOnlyList<EmployeeOption>> GetEmployeesAsync(CancellationToken cancellationToken = default)
    {
        // currentflag is the domain adventureworks2022_dbo.flag: NUMERIC(1,0), 1 = true.
        const string sql = @"
SELECT e.businessentityid,
       p.firstname || ' ' || p.lastname AS fullname,
       e.jobtitle::text AS jobtitle
FROM adventureworks2022_humanresources.employee AS e
INNER JOIN adventureworks2022_person.person AS p ON p.businessentityid = e.businessentityid
WHERE e.currentflag = 1
ORDER BY p.lastname, p.firstname;";

        await using var connection = new NpgsqlConnection(_connectionString);
        await using var command = new NpgsqlCommand(sql, connection);

        await connection.OpenAsync(cancellationToken);
        await using var reader = await command.ExecuteReaderAsync(cancellationToken);

        var employees = new List<EmployeeOption>();
        while (await reader.ReadAsync(cancellationToken))
        {
            employees.Add(new EmployeeOption(
                reader.GetInt32(0),
                reader.GetString(1),
                reader.GetString(2)));
        }

        return employees;
    }

    /// <summary>
    /// Calls the converted procedure adventureworks2022_dbo.uspgetemployeemanagers (was dbo.uspGetEmployeeManagers).
    /// AWS Transform turned its result set into an INOUT refcursor parameter (procedure-result-strategy: refcursor),
    /// so the call is: CALL the procedure with a cursor name, then FETCH ALL from that cursor, in one transaction
    /// (a refcursor only lives until the transaction ends). The procedure walks up the org chart with a recursive CTE
    /// over OrganizationNode, now a text path such as '/1/2/'.
    /// </summary>
    public async Task<IReadOnlyList<ManagerChainRow>> GetManagementChainAsync(int businessEntityId, CancellationToken cancellationToken = default)
    {
        await using var connection = new NpgsqlConnection(_connectionString);
        await connection.OpenAsync(cancellationToken);
        await using var transaction = await connection.BeginTransactionAsync(cancellationToken);

        await using (var call = new NpgsqlCommand(
            "CALL adventureworks2022_dbo.uspgetemployeemanagers(@BusinessEntityID, @Cursor);", connection, transaction))
        {
            call.Parameters.Add("@BusinessEntityID", NpgsqlDbType.Integer).Value = businessEntityId;
            call.Parameters.Add("@Cursor", NpgsqlDbType.Refcursor).Value = ResultCursorName;
            await call.ExecuteNonQueryAsync(cancellationToken);
        }

        var rows = new List<ManagerChainRow>();
        await using (var fetch = new NpgsqlCommand($"FETCH ALL FROM \"{ResultCursorName}\";", connection, transaction))
        await using (var reader = await fetch.ExecuteReaderAsync(cancellationToken))
        {
            while (await reader.ReadAsync(cancellationToken))
            {
                rows.Add(new ManagerChainRow(
                    reader.GetInt32(reader.GetOrdinal("recursionlevel")),
                    reader.GetInt32(reader.GetOrdinal("businessentityid")),
                    reader.GetString(reader.GetOrdinal("firstname")),
                    reader.GetString(reader.GetOrdinal("lastname")),
                    reader.GetString(reader.GetOrdinal("organizationnode")),
                    reader.GetString(reader.GetOrdinal("managerfirstname")),
                    reader.GetString(reader.GetOrdinal("managerlastname"))));
            }
        }

        await transaction.CommitAsync(cancellationToken);
        return rows;
    }
}
