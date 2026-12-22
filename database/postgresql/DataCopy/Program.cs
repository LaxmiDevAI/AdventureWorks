// Copies every row of SQL Server AdventureWorks2022 into the PostgreSQL schema created by the AWS Transform
// deployment script (schemas adventureworks2022_<lowercase source schema>, lowercase table and column names).
//
//   dotnet run --project database/postgresql/DataCopy
//
// Source: SQL Server on localhost, Windows authentication (override with SQLSERVER_CONNECTION).
// Target: PostgreSQL localhost:5432, database AdventureWorks2022, user postgres, password from PGPASSWORD
//         (override everything with PG_CONNECTION).
// Safe to run again: it empties the target tables first.
using System.Globalization;
using System.Text;
using Microsoft.Data.SqlClient;
using Npgsql;

const string TargetPrefix = "adventureworks2022_";

var sqlConnString = Environment.GetEnvironmentVariable("SQLSERVER_CONNECTION")
    ?? "Server=localhost;Database=AdventureWorks2022;Integrated Security=true;TrustServerCertificate=true";
var pgConnString = Environment.GetEnvironmentVariable("PG_CONNECTION")
    ?? new NpgsqlConnectionStringBuilder
    {
        Host = "localhost", Port = 5432, Database = "AdventureWorks2022", Username = "postgres",
        Password = Environment.GetEnvironmentVariable("PGPASSWORD"), CommandTimeout = 0
    }.ConnectionString;

await using var sql = new SqlConnection(sqlConnString);
await sql.OpenAsync();
await using var pg = new NpgsqlConnection(pgConnString);
await pg.OpenAsync();

// Target tables and their columns, in column order.
var targets = new List<(string Schema, string Table, List<string> Columns)>();
await using (var cmd = new NpgsqlCommand(@"
SELECT n.nspname, c.relname, array_agg(a.attname ORDER BY a.attnum)
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
JOIN pg_attribute a ON a.attrelid = c.oid AND a.attnum > 0 AND NOT a.attisdropped AND a.attgenerated = ''
WHERE c.relkind = 'r' AND n.nspname LIKE 'adventureworks2022\_%'
GROUP BY n.nspname, c.relname
ORDER BY 1, 2;", pg))
await using (var r = await cmd.ExecuteReaderAsync())
{
    while (await r.ReadAsync())
    {
        targets.Add((r.GetString(0), r.GetString(1), ((string[])r.GetValue(2)).ToList()));
    }
}

if (targets.Count == 0)
{
    Console.Error.WriteLine("No adventureworks2022_* tables found in PostgreSQL. Run 01-deploy-schema.sql first.");
    return 1;
}

// Source columns: schema.table -> column name (case-insensitive) -> (real name, type name).
var sourceColumns = new Dictionary<string, Dictionary<string, (string Name, string Type)>>(StringComparer.OrdinalIgnoreCase);
await using (var cmd = new SqlCommand(@"
SELECT s.name, t.name, c.name, TYPE_NAME(c.system_type_id), TYPE_NAME(c.user_type_id)
FROM sys.tables t JOIN sys.schemas s ON s.schema_id = t.schema_id JOIN sys.columns c ON c.object_id = t.object_id
WHERE t.is_ms_shipped = 0;", sql))
await using (var r = await cmd.ExecuteReaderAsync())
{
    while (await r.ReadAsync())
    {
        var key = r.GetString(0) + "." + r.GetString(1);
        if (!sourceColumns.TryGetValue(key, out var cols))
        {
            sourceColumns[key] = cols = new(StringComparer.OrdinalIgnoreCase);
        }
        var userType = r.GetString(4);
        var type = userType is "hierarchyid" or "geography" or "geometry" ? userType : r.GetString(3);
        cols[r.GetString(2)] = (r.GetString(2), type);
    }
}

static string Q(string ident) => "\"" + ident.Replace("\"", "\"\"") + "\"";

// Empty all target tables in one statement (FKs between them are fine that way).
await using (var cmd = new NpgsqlCommand(
    "TRUNCATE " + string.Join(", ", targets.Select(t => Q(t.Schema) + "." + Q(t.Table))) + ";", pg))
{
    await cmd.ExecuteNonQueryAsync();
}

// Load without firing triggers (they would rewrite Demographics, TransactionHistory, ...) or checking FKs row by row.
await using (var cmd = new NpgsqlCommand("SET session_replication_role = replica;", pg))
{
    await cmd.ExecuteNonQueryAsync();
}

var problems = new List<string>();
long totalRows = 0;
foreach (var (schema, table, columns) in targets)
{
    var sourceSchema = schema[TargetPrefix.Length..];
    if (!sourceColumns.TryGetValue(sourceSchema + "." + table, out var srcCols))
    {
        problems.Add($"{schema}.{table}: no source table {sourceSchema}.{table}");
        continue;
    }

    var loadCols = new List<string>();
    var selectExprs = new List<string>();
    var types = new List<string>();
    foreach (var col in columns)
    {
        if (!srcCols.TryGetValue(col, out var src))
        {
            problems.Add($"{schema}.{table}.{col}: no source column, left NULL/default");
            continue;
        }
        var b = "[" + src.Name.Replace("]", "]]") + "]";
        selectExprs.Add(src.Type switch
        {
            "hierarchyid" => b + ".ToString()",
            "geography" or "geometry" => b + ".STAsText()",
            "xml" => "CONVERT(nvarchar(max), " + b + ")",
            _ => b
        });
        loadCols.Add(col);
        types.Add(src.Type);
    }

    var select = $"SELECT {string.Join(", ", selectExprs)} FROM [{sourceSchema}].[{table}]";
    var copy = $"COPY {Q(schema)}.{Q(table)} ({string.Join(", ", loadCols.Select(Q))}) FROM STDIN (FORMAT csv)";

    long rows = 0;
    await using (var cmd = new SqlCommand(select, sql) { CommandTimeout = 0 })
    await using (var reader = await cmd.ExecuteReaderAsync())
    await using (var writer = await pg.BeginTextImportAsync(copy))
    {
        var line = new StringBuilder();
        while (await reader.ReadAsync())
        {
            line.Clear();
            for (var i = 0; i < loadCols.Count; i++)
            {
                if (i > 0) line.Append(',');
                if (reader.IsDBNull(i)) continue; // unquoted empty = NULL
                line.Append('"').Append(Format(reader.GetValue(i), types[i]).Replace("\"", "\"\"")).Append('"');
            }
            line.Append('\n');
            await writer.WriteAsync(line.ToString());
            rows++;
        }
    }
    totalRows += rows;
    Console.WriteLine($"{schema}.{table}: {rows} rows");
}

await using (var cmd = new NpgsqlCommand("SET session_replication_role = origin;", pg))
{
    await cmd.ExecuteNonQueryAsync();
}

// Move every identity sequence past the copied values so new rows get fresh IDs.
await using (var cmd = new NpgsqlCommand(@"
DO $$
DECLARE r record; v_max bigint;
BEGIN
  FOR r IN SELECT n.nspname, c.relname, a.attname
           FROM pg_attribute a JOIN pg_class c ON c.oid = a.attrelid JOIN pg_namespace n ON n.oid = c.relnamespace
           WHERE a.attidentity <> '' AND n.nspname LIKE 'adventureworks2022\_%'
  LOOP
    EXECUTE format('SELECT max(%I) FROM %I.%I', r.attname, r.nspname, r.relname) INTO v_max;
    IF v_max IS NOT NULL THEN
      PERFORM setval(pg_get_serial_sequence(format('%I.%I', r.nspname, r.relname), r.attname), v_max);
    END IF;
  END LOOP;
END $$;", pg))
{
    await cmd.ExecuteNonQueryAsync();
}

// Verify: the copied row counts must match the source.
var mismatches = 0;
foreach (var (schema, table, _) in targets)
{
    var sourceSchema = schema[TargetPrefix.Length..];
    if (!sourceColumns.ContainsKey(sourceSchema + "." + table)) continue;
    await using var sc = new SqlCommand($"SELECT COUNT_BIG(*) FROM [{sourceSchema}].[{table}]", sql);
    var srcCount = Convert.ToInt64(await sc.ExecuteScalarAsync());
    await using var pc = new NpgsqlCommand($"SELECT count(*) FROM {Q(schema)}.{Q(table)}", pg);
    var dstCount = Convert.ToInt64(await pc.ExecuteScalarAsync());
    if (srcCount != dstCount)
    {
        mismatches++;
        problems.Add($"{schema}.{table}: source {srcCount} rows, PostgreSQL {dstCount}");
    }
}

Console.WriteLine($"\nCopied {totalRows} rows into {targets.Count} tables. Row count mismatches: {mismatches}.");
foreach (var p in problems) Console.WriteLine("NOTE: " + p);
return mismatches == 0 ? 0 : 2;

static string Format(object value, string sourceType) => value switch
{
    bool b => b ? "1" : "0",
    DateTime d => d.ToString("yyyy-MM-dd HH:mm:ss.fff", CultureInfo.InvariantCulture),
    DateTimeOffset o => o.ToString("yyyy-MM-dd HH:mm:ss.fffffffzzz", CultureInfo.InvariantCulture),
    TimeSpan t => t.ToString(@"hh\:mm\:ss\.fffffff", CultureInfo.InvariantCulture),
    byte[] bytes => "\\x" + Convert.ToHexString(bytes),
    decimal m => m.ToString(CultureInfo.InvariantCulture),
    double f => f.ToString("R", CultureInfo.InvariantCulture),
    float f => f.ToString("R", CultureInfo.InvariantCulture),
    // nchar/char are blank padded in SQL Server; the target columns are CITEXT, which would keep the padding.
    string s when sourceType is "nchar" or "char" => s.TrimEnd(' '),
    IFormattable f => f.ToString(null, CultureInfo.InvariantCulture),
    _ => value.ToString() ?? string.Empty
};
