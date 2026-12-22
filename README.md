# AdventureWorks CRUD: a .NET 8 + SQL Server app to practice AWS Transform

An ASP.NET Core MVC app on **.NET 8** that does create, read, update and delete against the complete
**AdventureWorks2022** sample database on SQL Server running on your laptop. It is built to be the
"before" state for AWS Transform:

1. **AWS Transform for .NET** upgrades it from .NET 8 to **.NET 10**.
2. **AWS Transform for SQL Server** moves the database to **Aurora PostgreSQL** and rewrites the app's data access code.
   The `ExtractDatabaseMetadata.ps1` script that AWS gives you is step one of that.

.NET 8 reached end of support on 10 November 2026, so this is a realistic legacy app to modernize.

## About ExtractDatabaseMetadata.ps1

That script is **not** the AdventureWorks database. It is AWS's read only tool for AWS Transform for SQL Server.
It connects to a SQL Server you already have, exports the definitions (DDL) of tables, views, procedures,
functions, triggers and more, detects SSIS, SSRS, Agent jobs and similar features, and zips everything so you
can upload it to AWS Transform. It contains no data and no schema of its own.

So the order is: set up AdventureWorks2022 (step 2 below), run the app, **then** point the script at the database (step 5).
Do not edit the script. It is signed by AWS and editing it breaks the signature.

## What is in this folder

| Path | What it is |
|---|---|
| `AdventureWorksCrud.sln` | Solution (AWS Transform for .NET needs a solution file in the repo) |
| `src/AdventureWorksCrud.Web/` | The MVC app (net8.0, EF Core 8, Microsoft.Data.SqlClient) |
| `database/AdventureWorks2022_Setup.sql` | The one SQL file to run: restores AdventureWorks2022, creates the `aw_app` and `aws_extract` logins, tests everything |
| `database/docker-compose.yml` | SQL Server 2022 in Docker, for a Mac (Apple Silicon) or any Docker machine |

## What the app does

| Page | Table or object | How it talks to SQL Server |
|---|---|---|
| Products (list, search, filter, paging, create, edit, delete) | `Production.Product` | EF Core LINQ |
| Product details: stock level | `dbo.ufnGetStock` scalar function | EF Core raw SQL (`Database.SqlQuery`) |
| Categories and Subcategories (full CRUD) | `Production.ProductCategory`, `Production.ProductSubcategory` | EF Core LINQ |
| Departments (full CRUD) | `HumanResources.Department` | ADO.NET with hand written T-SQL (`TOP`, `SCOPE_IDENTITY()`, `GETDATE()`, `+` for strings) |
| Reports: Sales people | `Sales.vSalesPerson` view | EF Core keyless entity |
| Reports: Management chain | `dbo.uspGetEmployeeManagers` stored procedure (recursive CTE over `hierarchyid`) | ADO.NET stored procedure call |

Each style is something AWS Transform has to convert, so after the transformation every page is a test.
The app also shows friendly messages for SQL Server errors (foreign key 547, unique index 2601/2627, CHECK
constraints) and repeats the table's CHECK rules as form validation.

Deleting most original rows fails on purpose: an original product is used by orders and inventory, an original
department by employee history. SQL Server refuses and the app shows why. Rows you create yourself delete fine.

## Step 1. Start SQL Server 2022

Use **SQL Server 2022**. AWS Transform for SQL Server currently lists SQL Server 2008 R2 through 2022.
Any edition works, including the free Developer and Express editions.

### On a Mac (M1, M2, ...) with Docker

SQL Server does not run natively on macOS, so it runs in a Linux container through Rosetta.

1. Install Docker Desktop for Apple silicon. In Settings > General turn on
   **Use Rosetta for x86_64/amd64 emulation on Apple Silicon**. If macOS asks, install Rosetta:
   `softwareupdate --install-rosetta --agree-to-license`
2. Start SQL Server from the repo folder:
   ```bash
   docker compose -f database/docker-compose.yml up -d
   docker logs -f sql2022      # wait for "SQL Server is now ready for client connections", then Ctrl+C
   ```
   The `sa` password is `<SA_PASSWORD>` (set in the compose file). Port 1433 is published on 127.0.0.1 only.
3. Install the command line tools: `brew install sqlcmd` (and `brew install --cask powershell` for step 5).
   For a GUI, use VS Code with the **SQL Server (mssql)** extension.

### On Windows

1. Install **SQL Server 2022 Developer** (free) as the default instance, plus SQL Server Management Studio (SSMS).
2. Connect in SSMS with your Windows account (the one that installed SQL Server). That is enough for step 2.

A fresh install usually has two settings off that the app and the AWS script need: SQL Server logins
("SQL Server and Windows Authentication mode") and TCP/IP on port 1433. The setup script in step 2 switches both on
for you. They take effect after one restart of SQL Server, and the script tells you when.

If you prefer to do it by hand:
* SSMS: right click the server > Properties > Security > **SQL Server and Windows Authentication mode**.
* SQL Server Configuration Manager > SQL Server Network Configuration > Protocols for MSSQLSERVER > **TCP/IP: Enabled**,
  then on the IP Addresses tab under IPAll set **TCP Port** to 1433 and clear **TCP Dynamic Ports**.
* Restart SQL Server: SQL Server Configuration Manager > SQL Server Services > right click **SQL Server (MSSQLSERVER)** > Restart.

You may see SQL Server listening on port 1434 on 127.0.0.1. That is its built in admin connection, not a port for apps.

(Docker Desktop on Windows works too, with the same compose file as the Mac.)

## Step 2. Run the database setup script

`database/AdventureWorks2022_Setup.sql` is the one SQL file you run. In a single run it restores the complete
AdventureWorks2022 database, creates the app login and the AWS script login, signs in as the app login to test
the tables, view, function and stored procedure the app uses, and checks that SQL logins and TCP port 1433 are on.
The first row of its result grid says **READY**, **RESTART** or **NOT READY**, and every other row says OK or what to fix.

**The script cannot create the database on its own.** It restores Microsoft's backup file, because Microsoft
ships the complete database as a .bak (its plain .sql install script needs 68 separate data files).
If the script cannot find the .bak, it stops with a red error that lists every place it looked.
Download **AdventureWorks2022.bak** (about 200 MB):
https://github.com/Microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorks2022.bak

**Windows**
1. Put the backup in `C:\SQLBackups`. Quickest is PowerShell, which downloads it straight there:
   ```powershell
   New-Item -ItemType Directory -Force C:\SQLBackups | Out-Null
   curl.exe -L -o C:\SQLBackups\AdventureWorks2022.bak https://github.com/Microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorks2022.bak
   ```
   If you download it with a browser instead, **copy** it into `C:\SQLBackups` (copy and paste, not cut).
   Your Downloads and Desktop folders do not work: SQL Server runs as its own Windows account and cannot see them.
   (SQL Server's own Backup folder, for example `C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\Backup\`,
   and `C:\Temp` work too.)
2. Open `database/AdventureWorks2022_Setup.sql` in SSMS and press Execute. It restores the database, creates the logins,
   tests the app's queries and switches on SQL logins and TCP/IP port 1433. The first result row says **RESTART**.
   That is good news: the database is ready and only the restart in step 3 is left. To see AdventureWorks2022 in
   Object Explorer, right click **Databases** and choose **Refresh** (Object Explorer does not update by itself).
3. Restart SQL Server once: SQL Server Configuration Manager > SQL Server Services > right click
   **SQL Server (MSSQLSERVER)** > Restart. (Or in PowerShell opened as administrator: `Restart-Service MSSQLSERVER -Force`.)
   If Configuration Manager is not in the Start menu, press Windows+R, type `SQLServerManager16.msc` and press Enter.
4. Press Execute again. If SSMS shows a connection error the first time after the restart, press Execute once more
   (SSMS reconnects by itself). The first result row should now say **READY**.

With sqlcmd instead of SSMS: `sqlcmd -S localhost -E -C -i database\AdventureWorks2022_Setup.sql`
(for SQL Server Express use `-S localhost\SQLEXPRESS`).

**Mac / Docker**
```bash
curl -L -o ~/Downloads/AdventureWorks2022.bak https://github.com/Microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorks2022.bak
docker exec sql2022 mkdir -p /var/opt/mssql/backup
docker cp ~/Downloads/AdventureWorks2022.bak sql2022:/var/opt/mssql/backup/AdventureWorks2022.bak
sqlcmd -S localhost,1433 -U sa -P "<SA_PASSWORD>" -C -i database/AdventureWorks2022_Setup.sql
```

The script picks the backup that matches your SQL Server: on SQL Server 2019 it looks for AdventureWorks2019.bak,
and it tells you if the file you have is too new for your server. If the .bak is somewhere else, set `@BackupFile`
at the top of the script. Running the script again is safe: it keeps your existing database and data unless you
set `@FreshCopy = 1`. In SSMS, press F5 on the Databases folder in Object Explorer to see the new database.

The logins it creates:

| Login | Password | Used by | Permissions |
|---|---|---|---|
| `aw_app` | `<APP_PASSWORD>` | the app (`appsettings.json`) | read, write, execute in AdventureWorks2022 |
| `aws_extract` | `<EXTRACT_PASSWORD>` | `ExtractDatabaseMetadata.ps1` | VIEW SERVER STATE, VIEW ANY DEFINITION, user in AdventureWorks2022 and msdb |

These are practice passwords for a server that only your laptop can reach. To change them, edit the settings at
the top of the script, use printable ASCII without `/`, `@`, `"` or spaces (an AWS Transform requirement),
and update `appsettings.json`.

## Step 3. Run the app

You need the **.NET 8 SDK or newer**. The .NET 10 SDK can build it too, and because the project sets
`RollForward` to `Major`, it runs on the .NET 10 runtime when the .NET 8 runtime is not installed.

```bash
dotnet run --project src/AdventureWorksCrud.Web
```

Open http://localhost:5080. The Home page shows the server, database, .NET runtime and EF Core provider,
or tells you what to check if it cannot connect. In the console you can see every SQL statement EF Core sends.

Try this:

1. Products > New product. Example: name `Practice Road Bike`, number `PR-0001-58`, subcategory Road Bikes,
   cost `500`, price `1200`. Save, then edit it, then delete it.
2. Try to delete an original product such as `Road-150 Red, 62`. SQL Server refuses with error 547 and the app shows the foreign key.
3. Try to create a product whose name already exists. The unique index message appears.
4. Departments: create, edit and delete one (this page is ADO.NET with raw T-SQL).
5. Reports > Management chain: pick an employee to run the stored procedure.

## Step 4. Put the code on GitHub

AWS Transform reads your code from GitHub, GitHub Enterprise, Bitbucket, Azure DevOps, Amazon S3, or a zip upload.

```bash
git init
git add .
git commit -m "AdventureWorks CRUD app, .NET 8 + SQL Server"
git branch -M main
git remote add origin https://github.com/<your account>/AdventureWorksCrud.git
git push -u origin main
```

`.gitignore` keeps `bin`, `obj`, `.bak` files and the extraction output out of the repo.

## Step 5. Run ExtractDatabaseMetadata.ps1 against AdventureWorks2022

The script needs PowerShell, `sqlcmd`, and a SQL login (it does not support Windows authentication).
`-include` limits it to AdventureWorks2022, so it does not try other databases on your server.

**Windows (PowerShell, in the folder where you saved the script)**
```powershell
$pw = Read-Host -AsSecureString "Password for aws_extract"
.\ExtractDatabaseMetadata.ps1 -hostname "localhost" -port "1433" -username "aws_extract" -password $pw `
    -include "AdventureWorks2022" -outputDir "C:\aws-transform-output"
```

**Mac (run `pwsh` first, then in the folder where you saved the script)**
```powershell
$pw = Read-Host -AsSecureString "Password for aws_extract"
./ExtractDatabaseMetadata.ps1 -hostname "localhost" -port "1433" -username "aws_extract" -password $pw `
    -include "AdventureWorks2022" -outputDir "$HOME/aws-transform-output"
```

You get `localhost-extraction-<timestamp>.zip` in the output folder: one `.sql` file per object type,
`server_profile.json`, `sp_usage_stats.json`, README files and `extraction.log`. AdventureWorks exercises a lot
of it: user defined types, XML schema collections and XML indexes, computed columns, `hierarchyid`, spatial
columns, a DDL trigger, extended properties and more. The zip is what you upload to AWS Transform.

## Step 6. AWS Transform

You need an AWS account with IAM Identity Center enabled. Check the AWS Transform docs for the Regions
where SQL Server modernization runs.

### 6a. .NET 8 to .NET 10 (AWS Transform for .NET)

Create a .NET modernization job, connect the GitHub repo and choose **.NET 10** as the target.
AWS Transform writes to a new branch and leaves `main` alone. Run the new branch against the same SQL Server
and check every page still works.

### 6b. SQL Server to Aurora PostgreSQL (AWS Transform for SQL Server)

1. Create a SQL Server modernization job and choose to upload the extracted DDL (the offline source).
   Upload the zip from step 5.
2. Review the assessment and the transformation plan, then let it convert and validate the schema.
3. Deploy the schema. **The only deployment target is Amazon Aurora PostgreSQL**, which costs money while it
   runs. Use the smallest option (Aurora Serverless v2 for testing) and delete the cluster when you finish.
4. Optional, after the schema is deployed: connect the repo so AWS Transform converts the app code
   (Npgsql EF Core provider, connection string, the T-SQL in `DepartmentRepository.cs` and `ReportRepository.cs`).
   Point it at the .NET 10 branch from 6a.

Good to know:

* The offline upload carries schema only. AWS cannot reach SQL Server on your laptop, so moving the real rows
  with AWS DMS will not work from here. The job can generate synthetic test data instead.
* Want the converted database in your local PostgreSQL as well? Make the Aurora cluster reachable from your
  laptop, `pg_dump` it, restore it locally, and point the app's connection string at localhost.
* Doing 6a and 6b the other way round is also supported (the SQL Server job accepts .NET 6, 7, 8 and 10).
  Doing the .NET upgrade first changes one thing at a time.

## What to check after the transformation

* Home page: runtime should say .NET 10 and the provider should be the PostgreSQL (Npgsql) one.
* Products search: AdventureWorks uses a case insensitive collation, PostgreSQL `LIKE` is case sensitive.
  Does searching `road` still find "Road-150"?
* Product codes: `ProductLine`, `Class`, `Style` and unit codes are `nchar` (padded with spaces) in SQL Server.
* Departments: `TOP`, `SCOPE_IDENTITY()`, `GETDATE()` and `N'%' + @Search + N'%'` must become PostgreSQL SQL.
* Error messages: `SqlErrorMessages.cs` reads SQL Server error numbers (547, 2601, 2627). PostgreSQL uses
  SQLSTATE codes (23503, 23505, 23514), so the friendly messages need converting too.
* Management chain: PostgreSQL has no `hierarchyid`. See what the procedure and the `OrganizationNode` column became.
* Product details: `dbo.ufnGetStock` must exist as a PostgreSQL function. Sales people: `Sales.vSalesPerson` must exist as a view.
* Money columns: SQL Server `money` usually becomes `numeric(19,4)`.

## Troubleshooting

* **Login failed for user 'aw_app'**: run `database/AdventureWorks2022_Setup.sql` again and read its result grid.
  It recreates the login and flags it when SQL Server only allows Windows logins (mixed mode, step 1).
* **A network related or instance specific error**: SQL Server is not running, TCP/IP is off, or it is not on port 1433.
  On Windows, run the setup script (it switches TCP/IP on) and restart SQL Server.
  Port 1433 already taken on a Mac? Change the compose file to `"127.0.0.1:14330:1433"`, then use `localhost,14330`
  in `appsettings.json` and `-port "14330"` for the AWS script.
* **SQL Server seems to listen on port 1434**: on Windows that is its local Dedicated Admin Connection on 127.0.0.1,
  which only one administrator can use at a time. Never put 1434 in `appsettings.json`; switch on TCP/IP port 1433 instead.
* **The setup script says the database was NOT created**: read its FIX row. Usually the .bak is missing or in a
  folder SQL Server cannot see (the row lists every place it checked). Put it in `C:\SQLBackups` (Windows) or use
  the `docker cp` command above (Mac), or set `@BackupFile` at the top of the script, then run it again.
* **The script finished but you don't see the database in SSMS**: right click Databases in Object Explorer and
  choose Refresh (F5).
* **Container keeps stopping on a Mac**: make sure the Rosetta setting is on and Docker Desktop is up to date,
  and keep the 2022 image. SQL Server 2025 images have had problems under Rosetta on macOS 26.
* **"You must install or update .NET to run this application"**: install the .NET 8 runtime, or any .NET 9 or 10
  runtime (the project rolls forward to it).
* **"Failed to determine the https port for redirect"** in the console: harmless when you use the http profile.
* **Certificate errors**: `TrustServerCertificate=True` is in the connection string for the self signed local
  certificate. The AWS script handles this with `sqlcmd -C` itself.

## Project layout

```
src/AdventureWorksCrud.Web/
  Program.cs                   EF Core and ADO.NET registration, connection string "AdventureWorks"
  appsettings.json             connection string (aw_app login)
  Data/AdventureWorksContext.cs    EF Core DbContext, view mapping, ModifiedDate stamping
  Data/DepartmentRepository.cs     ADO.NET CRUD with raw T-SQL
  Data/ReportRepository.cs         ADO.NET stored procedure call
  Data/SqlErrorMessages.cs         SQL Server error numbers to friendly text
  Models/                      entities mapped with [Table] and [Column] onto the existing tables
  Controllers/  Views/         MVC pages
```
"# AdventureWorks" 
