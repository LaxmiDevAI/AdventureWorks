using Npgsql;

namespace AdventureWorksCrud.Web.Data;

/// <summary>
/// Builds the AdventureWorks PostgreSQL connection string in one place for Program.cs (EF Core),
/// DepartmentRepository and ReportRepository (ADO.NET).
/// The base string comes from ConnectionStrings:AdventureWorks (appsettings.json) and the password is
/// overridden from AdventureWorks:DbPassword (user secrets) or the ADVENTUREWORKS_DB_PASSWORD environment variable.
/// </summary>
public static class ConnectionStringFactory
{
    public const string ConnectionStringName = "AdventureWorks";
    public const string PasswordConfigKey = "AdventureWorks:DbPassword";
    public const string PasswordEnvironmentVariable = "ADVENTUREWORKS_DB_PASSWORD";

    public static string Build(IConfiguration config)
    {
        ArgumentNullException.ThrowIfNull(config);

        var baseConnectionString = config.GetConnectionString(ConnectionStringName);
        if (string.IsNullOrWhiteSpace(baseConnectionString))
        {
            throw new InvalidOperationException(
                $"Connection string '{ConnectionStringName}' is missing from appsettings.json.");
        }

        var builder = new NpgsqlConnectionStringBuilder(baseConnectionString);

        var password = config[PasswordConfigKey];
        if (string.IsNullOrEmpty(password))
        {
            password = Environment.GetEnvironmentVariable(PasswordEnvironmentVariable);
        }

        if (!string.IsNullOrEmpty(password))
        {
            builder.Password = password;
        }

        return builder.ConnectionString;
    }
}
