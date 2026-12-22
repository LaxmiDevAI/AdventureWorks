using System.Data;
using AdventureWorksCrud.Web.Models;
using Npgsql;
using NpgsqlTypes;

namespace AdventureWorksCrud.Web.Data;

/// <summary>
/// CRUD for HumanResources.Department with plain ADO.NET and hand written PostgreSQL SQL
/// (quoted identifiers, LIMIT, INSERT ... RETURNING, LOCALTIMESTAMP, || concatenation, ILIKE).
/// </summary>
public sealed class DepartmentRepository
{
    private readonly string _connectionString;

    public DepartmentRepository(IConfiguration configuration)
    {
        _connectionString = ConnectionStringFactory.Build(configuration);
    }

    public async Task<IReadOnlyList<Department>> GetAllAsync(string? search, CancellationToken cancellationToken = default)
    {
        const string sql = @"
SELECT d.departmentid, d.name, d.groupname, d.modifieddate,
       (SELECT COUNT(*)::int
          FROM adventureworks2022_humanresources.employeedepartmenthistory AS h
         WHERE h.departmentid = d.departmentid AND h.enddate IS NULL) AS ""CurrentEmployeeCount""
FROM adventureworks2022_humanresources.department AS d
WHERE @Search IS NULL
   OR d.name ILIKE '%' || @Search || '%'
   OR d.groupname ILIKE '%' || @Search || '%'
ORDER BY d.groupname, d.name;";

        await using var connection = new NpgsqlConnection(_connectionString);
        await using var command = new NpgsqlCommand(sql, connection);
        command.Parameters.Add("@Search", NpgsqlDbType.Varchar, 50).Value =
            string.IsNullOrWhiteSpace(search) ? DBNull.Value : search.Trim();

        await connection.OpenAsync(cancellationToken);
        await using var reader = await command.ExecuteReaderAsync(cancellationToken);

        var departments = new List<Department>();
        while (await reader.ReadAsync(cancellationToken))
        {
            departments.Add(ReadDepartment(reader));
        }

        return departments;
    }

    public async Task<Department?> GetByIdAsync(short departmentId, CancellationToken cancellationToken = default)
    {
        const string sql = @"
SELECT d.departmentid, d.name, d.groupname, d.modifieddate,
       (SELECT COUNT(*)::int
          FROM adventureworks2022_humanresources.employeedepartmenthistory AS h
         WHERE h.departmentid = d.departmentid AND h.enddate IS NULL) AS ""CurrentEmployeeCount""
FROM adventureworks2022_humanresources.department AS d
WHERE d.departmentid = @DepartmentID
LIMIT 1;";

        await using var connection = new NpgsqlConnection(_connectionString);
        await using var command = new NpgsqlCommand(sql, connection);
        command.Parameters.Add("@DepartmentID", NpgsqlDbType.Smallint).Value = departmentId;

        await connection.OpenAsync(cancellationToken);
        await using var reader = await command.ExecuteReaderAsync(cancellationToken);

        return await reader.ReadAsync(cancellationToken) ? ReadDepartment(reader) : null;
    }

    public async Task<int> CountAsync(CancellationToken cancellationToken = default)
    {
        const string sql = @"SELECT COUNT(*)::int FROM adventureworks2022_humanresources.department;";

        await using var connection = new NpgsqlConnection(_connectionString);
        await using var command = new NpgsqlCommand(sql, connection);

        await connection.OpenAsync(cancellationToken);
        var result = await command.ExecuteScalarAsync(cancellationToken);
        return Convert.ToInt32(result);
    }

    public async Task<IReadOnlyList<string>> GetGroupNamesAsync(CancellationToken cancellationToken = default)
    {
        const string sql = @"SELECT DISTINCT groupname FROM adventureworks2022_humanresources.department ORDER BY groupname;";

        await using var connection = new NpgsqlConnection(_connectionString);
        await using var command = new NpgsqlCommand(sql, connection);

        await connection.OpenAsync(cancellationToken);
        await using var reader = await command.ExecuteReaderAsync(cancellationToken);

        var groups = new List<string>();
        while (await reader.ReadAsync(cancellationToken))
        {
            groups.Add(reader.GetString(0));
        }

        return groups;
    }

    /// <summary>
    /// Department names are unique (index AK_Department_Name). The comparison is case-insensitive,
    /// as it was under SQL Server's case-insensitive AdventureWorks collation.
    /// </summary>
    public async Task<bool> NameExistsAsync(string name, short? excludeDepartmentId, CancellationToken cancellationToken = default)
    {
        const string sql = @"
SELECT CASE WHEN EXISTS (
    SELECT 1 FROM adventureworks2022_humanresources.department
    WHERE lower(name) = lower(@Name) AND (@ExcludeID IS NULL OR departmentid <> @ExcludeID)
) THEN 1 ELSE 0 END;";

        await using var connection = new NpgsqlConnection(_connectionString);
        await using var command = new NpgsqlCommand(sql, connection);
        command.Parameters.Add("@Name", NpgsqlDbType.Varchar, 50).Value = name;
        command.Parameters.Add("@ExcludeID", NpgsqlDbType.Smallint).Value =
            excludeDepartmentId.HasValue ? excludeDepartmentId.Value : DBNull.Value;

        await connection.OpenAsync(cancellationToken);
        var result = await command.ExecuteScalarAsync(cancellationToken);
        return Convert.ToInt32(result) == 1;
    }

    /// <summary>Inserts the row and returns the new IDENTITY value.</summary>
    public async Task<short> CreateAsync(Department department, CancellationToken cancellationToken = default)
    {
        const string sql = @"
INSERT INTO adventureworks2022_humanresources.department (name, groupname, modifieddate)
VALUES (@Name, @GroupName, LOCALTIMESTAMP)
RETURNING departmentid;";

        await using var connection = new NpgsqlConnection(_connectionString);
        await using var command = new NpgsqlCommand(sql, connection);
        command.Parameters.Add("@Name", NpgsqlDbType.Varchar, 50).Value = department.Name;
        command.Parameters.Add("@GroupName", NpgsqlDbType.Varchar, 50).Value = department.GroupName;

        await connection.OpenAsync(cancellationToken);
        var newId = await command.ExecuteScalarAsync(cancellationToken);
        return Convert.ToInt16(newId);
    }

    /// <summary>Returns false when no row has that ID any more.</summary>
    public async Task<bool> UpdateAsync(Department department, CancellationToken cancellationToken = default)
    {
        const string sql = @"
UPDATE adventureworks2022_humanresources.department
SET name = @Name,
    groupname = @GroupName,
    modifieddate = LOCALTIMESTAMP
WHERE departmentid = @DepartmentID;";

        await using var connection = new NpgsqlConnection(_connectionString);
        await using var command = new NpgsqlCommand(sql, connection);
        command.Parameters.Add("@Name", NpgsqlDbType.Varchar, 50).Value = department.Name;
        command.Parameters.Add("@GroupName", NpgsqlDbType.Varchar, 50).Value = department.GroupName;
        command.Parameters.Add("@DepartmentID", NpgsqlDbType.Smallint).Value = department.DepartmentID;

        await connection.OpenAsync(cancellationToken);
        return await command.ExecuteNonQueryAsync(cancellationToken) == 1;
    }

    /// <summary>
    /// Throws PostgresException with SqlState 23503 when employees (HumanResources.EmployeeDepartmentHistory) still reference the department.
    /// </summary>
    public async Task<bool> DeleteAsync(short departmentId, CancellationToken cancellationToken = default)
    {
        const string sql = @"DELETE FROM adventureworks2022_humanresources.department WHERE departmentid = @DepartmentID;";

        await using var connection = new NpgsqlConnection(_connectionString);
        await using var command = new NpgsqlCommand(sql, connection);
        command.Parameters.Add("@DepartmentID", NpgsqlDbType.Smallint).Value = departmentId;

        await connection.OpenAsync(cancellationToken);
        return await command.ExecuteNonQueryAsync(cancellationToken) == 1;
    }

    private static Department ReadDepartment(NpgsqlDataReader reader) => new()
    {
        DepartmentID = reader.GetInt16(reader.GetOrdinal("DepartmentID")),
        Name = reader.GetString(reader.GetOrdinal("Name")),
        GroupName = reader.GetString(reader.GetOrdinal("GroupName")),
        ModifiedDate = reader.GetDateTime(reader.GetOrdinal("ModifiedDate")),
        CurrentEmployeeCount = reader.GetInt32(reader.GetOrdinal("CurrentEmployeeCount"))
    };
}
