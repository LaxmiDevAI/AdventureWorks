/*
    AdventureWorks2022_Setup.sql   (version 4)
    The one SQL file to run before you start the AdventureWorks CRUD app on your laptop.

    IMPORTANT
      This script creates the database by restoring Microsoft's backup file AdventureWorks2022.bak.
      It cannot create the database without that file, so download it first (about 200 MB):
      https://github.com/Microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorks2022.bak

    Where to put the .bak (the script looks in all of these places by itself)
      Windows : C:\SQLBackups\        (the script creates this folder for you if it is missing)
                SQL Server's Backup folder, for example
                C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\Backup\
                C:\Temp\
                LocalDB only: your Downloads or Desktop folder
      Docker  : /var/opt/mssql/backup/ inside the container:
                docker exec sql2022 mkdir -p /var/opt/mssql/backup
                docker cp AdventureWorks2022.bak sql2022:/var/opt/mssql/backup/AdventureWorks2022.bak
      Anywhere else: set @BackupFile below to the full path.
      A normal SQL Server runs as its own Windows account, so it cannot see your Downloads or Desktop folder.

    What it does, in one run
      1. Restores the complete AdventureWorks2022 sample database from the backup.
      2. Creates (or resets) the logins aw_app (used by the app) and aws_extract (used by AWS's ExtractDatabaseMetadata.ps1).
      3. Signs in as aw_app and runs what the app runs: the tables, the view, the function and the stored procedure.
      4. Checks the server settings the app and the AWS script need: SQL logins allowed (mixed mode) and TCP/IP on port 1433.
         On Windows it switches them on for you when they are off (set @ConfigureServer = 0 to skip that).
         Those two settings take effect after you restart SQL Server once, then you run this script again.
    The first row of the result grid says one of these:
      READY      Everything is done. Start the app.
      RESTART    Good news: the database is restored and tested. Restart SQL Server once, then run this script again.
      NOT READY  The script ends with a red error message that says what to fix.
    SSMS Object Explorer does not update by itself: right click Databases and choose Refresh to see the new database.

    How to run it (signed in as sa, or as the Windows account that installed SQL Server)
      SSMS, or VS Code with the SQL Server (mssql) extension: open this file and press Execute.
      sqlcmd: sqlcmd -S localhost,1433 -U sa -P "<sa password>" -C -i AdventureWorks2022_Setup.sql

    Running it again is safe. It keeps an existing AdventureWorks2022 (and the rows you added)
    unless you set @FreshCopy = 1 below.
*/
USE [master];
SET NOCOUNT ON;

/* ============================ Settings you can change ============================ */
DECLARE @DatabaseName    sysname       = N'AdventureWorks2022';   /* appsettings.json and the AWS script use this name */
DECLARE @BackupFile      nvarchar(400) = N'';                     /* empty: search the places listed above */
DECLARE @FreshCopy       bit           = 0;                       /* 1: always restore a fresh copy (removes rows you added) */
DECLARE @ConfigureServer bit           = 1;                       /* 1: on Windows, switch on SQL logins (mixed mode) and TCP/IP port 1433 if they are off */
DECLARE @AppLogin        sysname       = N'aw_app';
DECLARE @AppPassword     nvarchar(128) = N'<APP_PASSWORD>';
DECLARE @ExtractLogin    sysname       = N'aws_extract';
DECLARE @ExtractPassword nvarchar(128) = N'<EXTRACT_PASSWORD>';
/* AWS Transform needs passwords made of printable ASCII without / @ " or spaces.
   If you change @AppPassword, change it in src/AdventureWorksCrud.Web/appsettings.json too. */
/* ================================================================================= */

DECLARE @Report TABLE (Seq int IDENTITY(1, 1), [Check] nvarchar(80) NOT NULL, Result nvarchar(10) NOT NULL, Details nvarchar(4000) NULL);
DECLARE @Files TABLE (
    LogicalName nvarchar(128) NULL, PhysicalName nvarchar(260) NULL, [Type] char(1) NULL, FileGroupName nvarchar(128) NULL,
    Size numeric(20, 0) NULL, MaxSize numeric(20, 0) NULL, FileID bigint NULL, CreateLSN numeric(25, 0) NULL,
    DropLSN numeric(25, 0) NULL, UniqueID uniqueidentifier NULL, ReadOnlyLSN numeric(25, 0) NULL, ReadWriteLSN numeric(25, 0) NULL,
    BackupSizeInBytes bigint NULL, SourceBlockSize int NULL, FileGroupID int NULL, LogGroupGUID uniqueidentifier NULL,
    DifferentialBaseLSN numeric(25, 0) NULL, DifferentialBaseGUID uniqueidentifier NULL, IsReadOnly bit NULL, IsPresent bit NULL,
    TDEThumbprint varbinary(32) NULL, SnapshotURL nvarchar(360) NULL);
DECLARE @Folders TABLE (Seq int IDENTITY(1, 1), Folder nvarchar(400) NOT NULL);
DECLARE @Names TABLE (Seq int NOT NULL, BakName nvarchar(60) NOT NULL);
DECLARE @Candidates TABLE (Seq int IDENTITY(1, 1), FilePath nvarchar(460) NOT NULL);

DECLARE @Ok bit = 1, @Sql nvarchar(max), @Move nvarchar(max) = N'', @Line nvarchar(4000);
DECLARE @Major int = CAST(SERVERPROPERTY('ProductMajorVersion') AS int);
DECLARE @Version nvarchar(128) = CAST(SERVERPROPERTY('ProductVersion') AS nvarchar(128));
DECLARE @IsLinux bit = CASE WHEN @@VERSION LIKE N'%Linux%' THEN 1 ELSE 0 END;
DECLARE @IsLocalDB bit = CASE WHEN CAST(SERVERPROPERTY('IsLocalDB') AS int) = 1 THEN 1 ELSE 0 END;
DECLARE @Sep nchar(1) = CASE WHEN @IsLinux = 1 THEN N'/' ELSE N'\' END;
DECLARE @Release nvarchar(60) = CASE @Major
        WHEN 13 THEN N'SQL Server 2016' WHEN 14 THEN N'SQL Server 2017' WHEN 15 THEN N'SQL Server 2019'
        WHEN 16 THEN N'SQL Server 2022' WHEN 17 THEN N'SQL Server 2025'
        ELSE CONCAT(N'SQL Server major version ', @Major) END;
DECLARE @BakName nvarchar(60) = CASE WHEN @Major >= 16 THEN N'AdventureWorks2022.bak'
                                     WHEN @Major = 15 THEN N'AdventureWorks2019.bak'
                                     WHEN @Major = 14 THEN N'AdventureWorks2017.bak'
                                     ELSE N'AdventureWorks2016.bak' END;
DECLARE @DownloadUrl nvarchar(200) = N'https://github.com/Microsoft/sql-server-samples/releases/download/adventureworks/' + @BakName;
DECLARE @BackupFolder nvarchar(400), @DataFolder nvarchar(400), @LogFolder nvarchar(400), @DbState nvarchar(60), @NeedRestore bit;
DECLARE @Found nvarchar(460), @Unreadable nvarchar(4000), @Tried nvarchar(max) = N'', @Path nvarchar(460), @Exists int;
DECLARE @c int, @cMax int, @SharedFolderReady bit = 0;
DECLARE @Products int, @Categories int, @Subcategories int, @Departments int, @SalesPeople int, @Stock int, @Chain int;
DECLARE @Ports nvarchar(200), @FirstPort nvarchar(10), @AdminPort nvarchar(10), @Ready bit;
DECLARE @LoginMode int, @AuthChanged bit = 0, @TcpEnabled int, @TcpPort nvarchar(50), @TcpDynamic nvarchar(50), @TcpChanged bit = 0;
DECLARE @Restart bit = 0, @DbOnline bit, @HasFix bit, @RestartHow nvarchar(400);
DECLARE @ServiceName nvarchar(128) = @@SERVICENAME;

RAISERROR(N'AdventureWorks setup on %s (%s)', 0, 1, @Release, @Version) WITH NOWAIT;

/* ============================ 0. Can this script run here? ============================ */
IF IS_SRVROLEMEMBER(N'sysadmin') <> 1
BEGIN
    SET @Ok = 0;
    INSERT INTO @Report ([Check], Result, Details)
    VALUES (N'Permissions', N'FIX', N'Run this script signed in as sa, or as the Windows account that installed SQL Server (a member of the sysadmin role).');
END;

IF @Ok = 1 AND (@Major IS NULL OR @Major < 13)
BEGIN
    SET @Ok = 0;
    INSERT INTO @Report ([Check], Result, Details)
    VALUES (N'SQL Server version', N'FIX', CONCAT(@Release, N' (', @Version, N') is too old for this setup. Install SQL Server 2022 (Developer or Express edition).'));
END;

/* ============================ 1. Find the backup and restore AdventureWorks2022 ============================ */
SET @DataFolder = CAST(SERVERPROPERTY('InstanceDefaultDataPath') AS nvarchar(400));
SET @LogFolder  = CAST(SERVERPROPERTY('InstanceDefaultLogPath') AS nvarchar(400));
IF @IsLinux = 1
    SET @BackupFolder = N'/var/opt/mssql/backup/';
ELSE
BEGIN
    SET @BackupFolder = CAST(SERVERPROPERTY('InstanceDefaultBackupPath') AS nvarchar(400));   /* SQL Server 2019 and newer */
    IF @BackupFolder IS NULL                                                                    /* SQL Server 2016 and 2017 */
    BEGIN
        BEGIN TRY
            EXEC master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'BackupDirectory', @BackupFolder OUTPUT;
        END TRY
        BEGIN CATCH
            SET @BackupFolder = NULL;
        END CATCH;
    END;
END;
IF @BackupFolder IS NULL SET @BackupFolder = @DataFolder;
IF RIGHT(@BackupFolder, 1) <> @Sep SET @BackupFolder += @Sep;
IF RIGHT(@DataFolder, 1)   <> @Sep SET @DataFolder   += @Sep;
IF RIGHT(@LogFolder, 1)    <> @Sep SET @LogFolder    += @Sep;

SET @DbState = (SELECT state_desc FROM sys.databases WHERE name = @DatabaseName);
SET @NeedRestore = CASE WHEN @FreshCopy = 1 OR @DbState IS NULL OR @DbState <> N'ONLINE' THEN 1 ELSE 0 END;

IF @Ok = 1 AND @NeedRestore = 0
    INSERT INTO @Report ([Check], Result, Details)
    VALUES (CONCAT(N'Restore ', @DatabaseName), N'SKIPPED',
            N'The database already exists and is online, so it was kept as it is. Set @FreshCopy = 1 at the top for a fresh copy.');

IF @Ok = 1 AND @NeedRestore = 1
BEGIN
    /* 1a. The places to look for the backup file, in order. */
    IF @IsLinux = 1
        INSERT INTO @Folders (Folder) VALUES (N'/var/opt/mssql/backup/'), (N'/var/opt/mssql/data/'), (N'/tmp/');
    ELSE
    BEGIN
        IF @IsLocalDB = 0
        BEGIN
            /* C:\SQLBackups is a folder you can copy into without admin rights and that SQL Server can read,
               because SQL Server creates it here. Nothing happens if it already exists. */
            BEGIN TRY
                EXEC master.dbo.xp_create_subdir N'C:\SQLBackups';
                SET @SharedFolderReady = 1;
            END TRY
            BEGIN CATCH
                SET @SharedFolderReady = 0;
            END CATCH;
            INSERT INTO @Folders (Folder) VALUES (N'C:\SQLBackups\');
        END;
        INSERT INTO @Folders (Folder) VALUES (@BackupFolder), (N'C:\Temp\');
        IF @IsLocalDB = 1 AND @DataFolder LIKE N'_:\Users\%'
            INSERT INTO @Folders (Folder) VALUES (@DataFolder + N'Downloads\'), (@DataFolder + N'Desktop\');
    END;
    INSERT INTO @Folders (Folder) SELECT @DataFolder WHERE NOT EXISTS (SELECT 1 FROM @Folders WHERE Folder = @DataFolder);

    /* The backup that matches this SQL Server first, then AdventureWorks2022.bak (to explain a version mismatch). */
    INSERT INTO @Names (Seq, BakName) VALUES (1, @BakName);
    IF @BakName <> N'AdventureWorks2022.bak'
        INSERT INTO @Names (Seq, BakName) VALUES (2, N'AdventureWorks2022.bak');

    IF NULLIF(LTRIM(RTRIM(@BackupFile)), N'') IS NOT NULL
        INSERT INTO @Candidates (FilePath) VALUES (LTRIM(RTRIM(@BackupFile)));
    INSERT INTO @Candidates (FilePath)
    SELECT f.Folder + n.BakName FROM @Names AS n CROSS JOIN @Folders AS f ORDER BY n.Seq, f.Seq;

    /* 1b. Try each place until SQL Server can read a backup there. */
    SET @cMax = (SELECT MAX(Seq) FROM @Candidates);
    SET @c = 1;
    WHILE @c <= @cMax AND @Found IS NULL
    BEGIN
        SELECT @Path = FilePath FROM @Candidates WHERE Seq = @c;
        SET @Tried += CASE WHEN @Tried = N'' THEN N'' ELSE N'; ' END + @Path;

        /* Is the file there? (SQL Server 2017 and newer can tell; older versions just try to read it.) */
        SET @Exists = NULL;
        IF @Major >= 14
        BEGIN
            BEGIN TRY
                EXEC sys.sp_executesql N'SELECT @e = file_exists FROM sys.dm_os_file_exists(@p);',
                     N'@p nvarchar(460), @e int OUTPUT', @p = @Path, @e = @Exists OUTPUT;
            END TRY
            BEGIN CATCH
                SET @Exists = NULL;
            END CATCH;
        END;

        IF @Exists IS NULL OR @Exists = 1
        BEGIN
            DELETE FROM @Files;
            BEGIN TRY
                /* The backup's own file list gives the logical names to MOVE to this server's folders. */
                INSERT INTO @Files
                EXEC sys.sp_executesql N'RESTORE FILELISTONLY FROM DISK = @File;', N'@File nvarchar(460)', @File = @Path;
                SET @Found = @Path;
            END TRY
            BEGIN CATCH
                IF ERROR_NUMBER() = 213
                BEGIN
                    /* This SQL Server version returns a different column list. Use the names stored in AdventureWorks2022.bak. */
                    DELETE FROM @Files;
                    INSERT INTO @Files (LogicalName, [Type], FileID)
                    VALUES (N'AdventureWorks2022', 'D', 1), (N'AdventureWorks2022_log', 'L', 2);
                    SET @Found = @Path;
                END
                ELSE IF @Exists = 1 AND @Unreadable IS NULL
                    SET @Unreadable = CONCAT(N'Found ', @Path, N', but SQL Server could not read it as a backup (', ERROR_MESSAGE(), N').',
                        CASE WHEN @Path LIKE N'%AdventureWorks2022.bak' AND @Major < 16
                             THEN CONCAT(N' AdventureWorks2022.bak needs SQL Server 2022 or newer, and this server is ', @Release,
                                         N'. Download ', @BakName, N' from ', @DownloadUrl, N' and put it in the same folder.')
                             ELSE N' The download may be incomplete (download it again), or SQL Server may not be allowed to read that folder (use one of the folders listed at the top of this file).' END);
            END CATCH;
        END;

        SET @c += 1;
    END;

    IF @Found IS NULL
    BEGIN
        SET @Ok = 0;
        INSERT INTO @Report ([Check], Result, Details)
        VALUES (N'Backup file', N'FIX', COALESCE(@Unreadable,
            CONCAT(N'No ', @BakName, N' was found, so the database was NOT created. ',
                   CASE WHEN @IsLinux = 1
                            THEN CONCAT(N'Download it from ', @DownloadUrl,
                                        N' and copy it into the container with docker exec and docker cp (see the notes at the top of this file).')
                        WHEN @IsLocalDB = 1
                            THEN CONCAT(N'Download it from ', @DownloadUrl, N' into your Downloads folder.')
                        ELSE CONCAT(N'Quickest way, in PowerShell: curl.exe -L -o "',
                                    CASE WHEN @SharedFolderReady = 1 THEN N'C:\SQLBackups\' ELSE @BackupFolder END, @BakName, N'" ', @DownloadUrl,
                                    N' If you download it with a browser instead, copy it into ',
                                    CASE WHEN @SharedFolderReady = 1 THEN N'C:\SQLBackups' ELSE @BackupFolder END,
                                    N' with copy and paste (not cut): SQL Server runs as its own Windows account and cannot read your Downloads or Desktop folder.') END,
                   N' Then run this script again. Places checked: ', @Tried)));
    END
    ELSE
    BEGIN
        SET @BackupFile = @Found;
        RAISERROR(N'Using the backup %s', 0, 1, @BackupFile) WITH NOWAIT;

        SELECT @Move = @Move + N', MOVE N''' + REPLACE(LogicalName, N'''', N'''''') + N''' TO N'''
             + REPLACE(CASE WHEN [Type] = 'L' THEN @LogFolder + @DatabaseName + N'_log'
                                                    + CASE WHEN FileID = 2 THEN N'' ELSE CAST(FileID AS nvarchar(20)) END + N'.ldf'
                            WHEN FileID = 1   THEN @DataFolder + @DatabaseName + N'.mdf'
                            WHEN [Type] = 'D' THEN @DataFolder + @DatabaseName + N'_' + LogicalName + N'.ndf'
                            ELSE @DataFolder + @DatabaseName + N'_' + LogicalName END,
                       N'''', N'''''') + N''''
        FROM @Files;

        BEGIN TRY
            IF @DbState = N'ONLINE'
            BEGIN
                /* Disconnect everyone (SSMS windows, the app) and keep them out, so the restore can replace the database. */
                SET @Sql = N'ALTER DATABASE ' + QUOTENAME(@DatabaseName) + N' SET OFFLINE WITH ROLLBACK IMMEDIATE;';
                EXEC sys.sp_executesql @Sql;
            END;

            RAISERROR(N'Restoring %s. This takes a minute or two.', 0, 1, @DatabaseName) WITH NOWAIT;
            SET @Sql = N'RESTORE DATABASE ' + QUOTENAME(@DatabaseName) + N' FROM DISK = @File WITH REPLACE, RECOVERY, STATS = 10' + @Move + N';';
            EXEC sys.sp_executesql @Sql, N'@File nvarchar(460)', @File = @BackupFile;

            INSERT INTO @Report ([Check], Result, Details)
            VALUES (CONCAT(N'Restore ', @DatabaseName), N'OK', CONCAT(N'Restored from ', @BackupFile, N'. Data files are in ', @DataFolder, N'.'));
        END TRY
        BEGIN CATCH
            SET @Ok = 0;
            INSERT INTO @Report ([Check], Result, Details)
            VALUES (CONCAT(N'Restore ', @DatabaseName), N'FAILED',
                    CONCAT(N'The restore stopped, so the database was NOT created. SQL Server said: ', ERROR_MESSAGE(),
                           N' Check that the disk has about 1 GB free.'));

            /* If the old copy was taken offline and the restore did not replace it, bring it back. */
            IF EXISTS (SELECT 1 FROM sys.databases WHERE name = @DatabaseName AND state_desc = N'OFFLINE')
            BEGIN
                SET @Sql = N'ALTER DATABASE ' + QUOTENAME(@DatabaseName) + N' SET ONLINE;';
                BEGIN TRY
                    EXEC sys.sp_executesql @Sql;
                END TRY
                BEGIN CATCH
                    INSERT INTO @Report ([Check], Result, Details)
                    VALUES (CONCAT(N'Bring ', @DatabaseName, N' back online'), N'FAILED', ERROR_MESSAGE());
                END CATCH;
            END;
        END CATCH;

        /* The backup remembers an owner from Microsoft's machine. Make sa the owner on this server. */
        IF @Ok = 1
        BEGIN
            BEGIN TRY
                SET @Sql = N'ALTER AUTHORIZATION ON DATABASE::' + QUOTENAME(@DatabaseName) + N' TO ' + QUOTENAME(SUSER_SNAME(0x01)) + N';';
                EXEC sys.sp_executesql @Sql;
            END TRY
            BEGIN CATCH
                INSERT INTO @Report ([Check], Result, Details)
                VALUES (N'Database owner', N'NOTE', CONCAT(N'Could not change the owner to sa (not needed by the app): ', ERROR_MESSAGE()));
            END CATCH;
        END;
    END;
END;

/* ============================ 2. Logins and permissions ============================ */
IF @Ok = 1
BEGIN
    BEGIN TRY
        RAISERROR(N'Creating the logins %s and %s', 0, 1, @AppLogin, @ExtractLogin) WITH NOWAIT;

        /* App login: create it, or make an existing one match the settings above.
           The password is only set again when it differs, because a Windows password policy may refuse a reused password. */
        SET @Sql = CASE
                       WHEN SUSER_ID(@AppLogin) IS NULL
                           THEN N'CREATE LOGIN ' + QUOTENAME(@AppLogin) + N' WITH PASSWORD = N' + QUOTENAME(@AppPassword, N'''')
                              + N', DEFAULT_DATABASE = ' + QUOTENAME(@DatabaseName) + N', CHECK_EXPIRATION = OFF;'
                       WHEN EXISTS (SELECT 1 FROM sys.sql_logins WHERE name = @AppLogin AND PWDCOMPARE(@AppPassword, password_hash) = 1)
                           THEN N'ALTER LOGIN ' + QUOTENAME(@AppLogin) + N' WITH DEFAULT_DATABASE = ' + QUOTENAME(@DatabaseName) + N';'
                       ELSE N'ALTER LOGIN ' + QUOTENAME(@AppLogin) + N' WITH PASSWORD = N' + QUOTENAME(@AppPassword, N'''')
                          + N', DEFAULT_DATABASE = ' + QUOTENAME(@DatabaseName) + N', CHECK_EXPIRATION = OFF;'
                   END
                 + N' ALTER LOGIN ' + QUOTENAME(@AppLogin) + N' ENABLE;';
        EXEC sys.sp_executesql @Sql;

        /* AWS extraction login with the server permissions ExtractDatabaseMetadata.ps1 documents. */
        SET @Sql = CASE
                       WHEN SUSER_ID(@ExtractLogin) IS NULL
                           THEN N'CREATE LOGIN ' + QUOTENAME(@ExtractLogin) + N' WITH PASSWORD = N' + QUOTENAME(@ExtractPassword, N'''')
                              + N', DEFAULT_DATABASE = [master], CHECK_EXPIRATION = OFF;'
                       WHEN EXISTS (SELECT 1 FROM sys.sql_logins WHERE name = @ExtractLogin AND PWDCOMPARE(@ExtractPassword, password_hash) = 1)
                           THEN N''
                       ELSE N'ALTER LOGIN ' + QUOTENAME(@ExtractLogin) + N' WITH PASSWORD = N' + QUOTENAME(@ExtractPassword, N'''')
                          + N', CHECK_EXPIRATION = OFF;'
                   END
                 + N' ALTER LOGIN ' + QUOTENAME(@ExtractLogin) + N' ENABLE;'
                 + N' GRANT VIEW SERVER STATE TO ' + QUOTENAME(@ExtractLogin) + N';'
                 + N' GRANT VIEW ANY DEFINITION TO ' + QUOTENAME(@ExtractLogin) + N';';
        EXEC sys.sp_executesql @Sql;

        /* Users inside AdventureWorks2022. A fresh restore never contains them, so they are added every time. */
        SET @Sql = N'USE ' + QUOTENAME(@DatabaseName) + N';'
                 + N' IF USER_ID(N' + QUOTENAME(@AppLogin, N'''') + N') IS NULL CREATE USER ' + QUOTENAME(@AppLogin) + N' FOR LOGIN ' + QUOTENAME(@AppLogin) + N';'
                 + N' ELSE ALTER USER ' + QUOTENAME(@AppLogin) + N' WITH LOGIN = ' + QUOTENAME(@AppLogin) + N';'
                 + N' ALTER ROLE [db_datareader] ADD MEMBER ' + QUOTENAME(@AppLogin) + N';'
                 + N' ALTER ROLE [db_datawriter] ADD MEMBER ' + QUOTENAME(@AppLogin) + N';'
                 + N' GRANT EXECUTE ON SCHEMA::[dbo] TO ' + QUOTENAME(@AppLogin) + N';'
                 + N' IF USER_ID(N' + QUOTENAME(@ExtractLogin, N'''') + N') IS NULL CREATE USER ' + QUOTENAME(@ExtractLogin) + N' FOR LOGIN ' + QUOTENAME(@ExtractLogin) + N';'
                 + N' ELSE ALTER USER ' + QUOTENAME(@ExtractLogin) + N' WITH LOGIN = ' + QUOTENAME(@ExtractLogin) + N';'
                 + N' GRANT VIEW DEFINITION TO ' + QUOTENAME(@ExtractLogin) + N';'
                 + N' GRANT VIEW DATABASE STATE TO ' + QUOTENAME(@ExtractLogin) + N';';
        EXEC sys.sp_executesql @Sql;

        /* Optional msdb read access, so the AWS script can detect Agent jobs, Database Mail and SSIS packages. */
        SET @Sql = N'USE [msdb];'
                 + N' IF USER_ID(N' + QUOTENAME(@ExtractLogin, N'''') + N') IS NULL CREATE USER ' + QUOTENAME(@ExtractLogin) + N' FOR LOGIN ' + QUOTENAME(@ExtractLogin) + N';'
                 + N' ELSE ALTER USER ' + QUOTENAME(@ExtractLogin) + N' WITH LOGIN = ' + QUOTENAME(@ExtractLogin) + N';'
                 + N' ALTER ROLE [db_datareader] ADD MEMBER ' + QUOTENAME(@ExtractLogin) + N';';
        EXEC sys.sp_executesql @Sql;

        INSERT INTO @Report ([Check], Result, Details)
        VALUES (CONCAT(N'Login ', @AppLogin), N'OK',
                CONCAT(N'Password ', @AppPassword, N'. Reads and writes data and runs procedures and functions in ', @DatabaseName, N'.')),
               (CONCAT(N'Login ', @ExtractLogin), N'OK',
                CONCAT(N'Password ', @ExtractPassword, N'. VIEW SERVER STATE and VIEW ANY DEFINITION, with a user in ', @DatabaseName, N' and msdb.'));
    END TRY
    BEGIN CATCH
        SET @Ok = 0;
        INSERT INTO @Report ([Check], Result, Details)
        VALUES (N'Logins', N'FAILED',
                CONCAT(N'SQL Server said: ', ERROR_MESSAGE(),
                       CASE WHEN ERROR_NUMBER() IN (15116, 15118) THEN N' Your Windows password policy rejected the password. Choose a longer one at the top of this script and in appsettings.json.' ELSE N'' END));
    END CATCH;
END;

/* ============================ 3. Run what the app runs, as aw_app ============================ */
IF @Ok = 1
BEGIN
    RAISERROR(N'Testing the app queries as %s', 0, 1, @AppLogin) WITH NOWAIT;

    SET @Sql = N'USE ' + QUOTENAME(@DatabaseName) + N';
EXECUTE AS LOGIN = @Login;
BEGIN TRY
    SELECT @Products = COUNT(*) FROM [Production].[Product];
    SELECT @Categories = COUNT(*) FROM [Production].[ProductCategory];
    SELECT @Subcategories = COUNT(*) FROM [Production].[ProductSubcategory];
    SELECT @Departments = COUNT(*) FROM [HumanResources].[Department];
    SELECT @SalesPeople = COUNT(*) FROM [Sales].[vSalesPerson];
    SET @Stock = [dbo].[ufnGetStock](1);
    CREATE TABLE #Chain (RecursionLevel int, BusinessEntityID int, FirstName nvarchar(50), LastName nvarchar(50),
                         OrganizationNode nvarchar(4000), ManagerFirstName nvarchar(50), ManagerLastName nvarchar(50));
    INSERT INTO #Chain EXEC [dbo].[uspGetEmployeeManagers] @BusinessEntityID = 2;
    SELECT @Chain = COUNT(*) FROM #Chain;
    DROP TABLE #Chain;
    REVERT;
END TRY
BEGIN CATCH
    REVERT;
    THROW;
END CATCH;';

    BEGIN TRY
        EXEC sys.sp_executesql @Sql,
             N'@Login sysname, @Products int OUTPUT, @Categories int OUTPUT, @Subcategories int OUTPUT, @Departments int OUTPUT,
               @SalesPeople int OUTPUT, @Stock int OUTPUT, @Chain int OUTPUT',
             @Login = @AppLogin, @Products = @Products OUTPUT, @Categories = @Categories OUTPUT, @Subcategories = @Subcategories OUTPUT,
             @Departments = @Departments OUTPUT, @SalesPeople = @SalesPeople OUTPUT, @Stock = @Stock OUTPUT, @Chain = @Chain OUTPUT;

        INSERT INTO @Report ([Check], Result, Details)
        VALUES (N'App test: tables', N'OK',
                CONCAT(@Products, N' products, ', @Categories, N' categories, ', @Subcategories, N' subcategories, ', @Departments, N' departments')),
               (N'App test: view Sales.vSalesPerson', N'OK', CONCAT(@SalesPeople, N' sales people')),
               (N'App test: function dbo.ufnGetStock', N'OK', CONCAT(N'Stock for product 1: ', @Stock)),
               (N'App test: procedure dbo.uspGetEmployeeManagers', N'OK', CONCAT(@Chain, N' row(s) for employee 2'));
    END TRY
    BEGIN CATCH
        INSERT INTO @Report ([Check], Result, Details)
        VALUES (CONCAT(N'App test as ', @AppLogin), N'FAILED',
                CONCAT(N'SQL Server said: ', ERROR_MESSAGE(),
                       CASE WHEN ERROR_NUMBER() = 208
                            THEN N' Make sure you restored the full AdventureWorks2022.bak, not AdventureWorksLT or AdventureWorksDW.'
                            ELSE N'' END));
    END CATCH;
END;

/* ============================ 4. Server settings the app and the AWS script need ============================ */
IF @IsLocalDB = 1
    INSERT INTO @Report ([Check], Result, Details)
    VALUES (N'LocalDB', N'NOTE',
            N'This is SQL Server Express LocalDB. The database works here, but LocalDB does not listen on TCP port 1433, so the app needs Server=(localdb)\MSSQLLocalDB;Database=AdventureWorks2022;Trusted_Connection=True;TrustServerCertificate=True in appsettings.json, and AWS''s extraction script cannot connect to it. For the AWS Transform step, install SQL Server 2022 Express or Developer edition.');

/* 4a. SQL Server logins (mixed mode). The app signs in as aw_app, and AWS's extraction script only supports SQL logins. */
IF CAST(SERVERPROPERTY('IsIntegratedSecurityOnly') AS int) = 0
    INSERT INTO @Report ([Check], Result, Details)
    VALUES (N'SQL Server authentication', N'OK', N'SQL Server and Windows authentication (mixed mode) is on.');
ELSE
BEGIN
    IF @IsLinux = 0 AND @IsLocalDB = 0
    BEGIN
        BEGIN TRY
            EXEC master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', @LoginMode OUTPUT;
            IF ISNULL(@LoginMode, 1) <> 2 AND @ConfigureServer = 1
            BEGIN
                /* The same setting SSMS saves for "SQL Server and Windows Authentication mode". */
                EXEC master.dbo.xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', N'REG_DWORD', 2;
                EXEC master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', @LoginMode OUTPUT;
                IF @LoginMode = 2 SET @AuthChanged = 1;
            END;
        END TRY
        BEGIN CATCH
            SET @LoginMode = NULL;
        END CATCH;
    END;

    IF @LoginMode = 2
    BEGIN
        SET @Restart = 1;
        INSERT INTO @Report ([Check], Result, Details)
        VALUES (N'SQL Server authentication', N'RESTART',
                CASE WHEN @AuthChanged = 1
                     THEN N'This script switched on SQL Server and Windows authentication (mixed mode). It takes effect after you restart SQL Server.'
                     ELSE N'SQL Server and Windows authentication (mixed mode) is set, but it takes effect only after you restart SQL Server.' END);
    END
    ELSE
        INSERT INTO @Report ([Check], Result, Details)
        VALUES (N'SQL Server authentication', N'FIX',
                N'Only Windows logins are allowed, so aw_app and aws_extract cannot sign in. In SSMS: right click the server > Properties > Security > "SQL Server and Windows Authentication mode", then restart SQL Server.');
END;

/* 4b. TCP/IP on port 1433. Listeners on 127.0.0.1 and ::1 are left out on purpose: that is SQL Server's local
       Dedicated Admin Connection (port 1434 on a default instance). It is always there and apps cannot use it. */
BEGIN TRY
    SELECT @Ports = COALESCE(@Ports + N', ', N'') + CAST(l.port AS nvarchar(10))
    FROM (SELECT DISTINCT port FROM sys.dm_tcp_listener_states
          WHERE type_desc = N'TSQL' AND ip_address NOT IN (N'127.0.0.1', N'::1')) AS l;

    SET @FirstPort = (SELECT TOP (1) CAST(port AS nvarchar(10)) FROM sys.dm_tcp_listener_states
                      WHERE type_desc = N'TSQL' AND ip_address NOT IN (N'127.0.0.1', N'::1')
                      ORDER BY CASE WHEN port = 1433 THEN 0 ELSE 1 END, port);

    SET @AdminPort = (SELECT TOP (1) CAST(port AS nvarchar(10)) FROM sys.dm_tcp_listener_states
                      WHERE type_desc = N'TSQL' AND ip_address IN (N'127.0.0.1', N'::1') ORDER BY port);
END TRY
BEGIN CATCH
    SET @Ports = NULL;
END CATCH;

IF @IsLinux = 0 AND @IsLocalDB = 0
BEGIN
    BEGIN TRY
        SELECT @TcpEnabled = CAST(value_data AS int) FROM sys.dm_server_registry
        WHERE registry_key LIKE N'%\SuperSocketNetLib\Tcp' AND value_name = N'Enabled';
        SELECT @TcpPort = CAST(value_data AS nvarchar(50)) FROM sys.dm_server_registry
        WHERE registry_key LIKE N'%\SuperSocketNetLib\Tcp\IPAll' AND value_name = N'TcpPort';
        SELECT @TcpDynamic = CAST(value_data AS nvarchar(50)) FROM sys.dm_server_registry
        WHERE registry_key LIKE N'%\SuperSocketNetLib\Tcp\IPAll' AND value_name = N'TcpDynamicPorts';
    END TRY
    BEGIN CATCH
        SET @TcpEnabled = NULL;
    END CATCH;
END;

IF (N', ' + ISNULL(@Ports, N'') + N',') LIKE N'%, 1433,%'
    INSERT INTO @Report ([Check], Result, Details)
    VALUES (N'TCP/IP', N'OK',
            CASE WHEN @IsLinux = 1
                 THEN N'Listening on port 1433 inside the container. Your laptop reaches it on the port published in docker-compose.yml (1433 unless you changed it).'
                 ELSE N'Listening on port 1433.' END);
ELSE IF @IsLinux = 1 OR @IsLocalDB = 1
    INSERT INTO @Report ([Check], Result, Details)
    VALUES (N'TCP/IP', N'FIX',
            CONCAT(N'SQL Server is not listening on TCP port 1433', CASE WHEN @Ports IS NULL THEN N'' ELSE CONCAT(N' (it listens on ', @Ports, N')') END,
                   N', but the app and the AWS script connect with localhost,1433.'));
ELSE
BEGIN
    IF @ConfigureServer = 1 AND (ISNULL(@TcpEnabled, 0) <> 1 OR ISNULL(@TcpPort, N'') <> N'1433' OR ISNULL(@TcpDynamic, N'') <> N'')
    BEGIN
        BEGIN TRY
            /* The same settings SQL Server Configuration Manager saves: TCP/IP enabled, IPAll on the fixed port 1433, no dynamic port. */
            EXEC master.dbo.xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer\SuperSocketNetLib\Tcp', N'Enabled', N'REG_DWORD', 1;
            EXEC master.dbo.xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer\SuperSocketNetLib\Tcp\IPAll', N'TcpPort', N'REG_SZ', N'1433';
            EXEC master.dbo.xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer\SuperSocketNetLib\Tcp\IPAll', N'TcpDynamicPorts', N'REG_SZ', N'';
            SET @TcpChanged = 1;
        END TRY
        BEGIN CATCH
            SET @TcpChanged = 0;
        END CATCH;

        /* Read the settings back: only what was really saved counts. */
        BEGIN TRY
            SELECT @TcpEnabled = CAST(value_data AS int) FROM sys.dm_server_registry
            WHERE registry_key LIKE N'%\SuperSocketNetLib\Tcp' AND value_name = N'Enabled';
            SELECT @TcpPort = CAST(value_data AS nvarchar(50)) FROM sys.dm_server_registry
            WHERE registry_key LIKE N'%\SuperSocketNetLib\Tcp\IPAll' AND value_name = N'TcpPort';
            SELECT @TcpDynamic = CAST(value_data AS nvarchar(50)) FROM sys.dm_server_registry
            WHERE registry_key LIKE N'%\SuperSocketNetLib\Tcp\IPAll' AND value_name = N'TcpDynamicPorts';
        END TRY
        BEGIN CATCH
            SET @TcpEnabled = NULL;
        END CATCH;
    END;

    IF @TcpEnabled = 1 AND @TcpPort = N'1433' AND ISNULL(@TcpDynamic, N'') = N''
    BEGIN
        SET @Restart = 1;
        INSERT INTO @Report ([Check], Result, Details)
        VALUES (N'TCP/IP', N'RESTART',
                CONCAT(CASE WHEN @TcpChanged = 1
                            THEN N'This script switched on TCP/IP with port 1433. It takes effect after you restart SQL Server.'
                            ELSE N'TCP/IP is set to port 1433, but SQL Server is not listening on it yet, so restart SQL Server. If it still is not listening after a restart, another program is using port 1433 (for example a SQL Server Docker container).' END,
                       CASE WHEN @Ports IS NOT NULL THEN CONCAT(N' Right now it listens on port ', @Ports, N'.')
                            WHEN @AdminPort IS NOT NULL THEN CONCAT(N' Right now it only listens on 127.0.0.1 port ', @AdminPort, N', its local admin connection, which apps cannot use.')
                            ELSE N'' END));
    END
    ELSE
        INSERT INTO @Report ([Check], Result, Details)
        VALUES (N'TCP/IP', N'FIX',
                CONCAT(N'SQL Server is not listening on TCP port 1433',
                       CASE WHEN @Ports IS NOT NULL THEN CONCAT(N' (it listens on ', @Ports, N')')
                            WHEN @AdminPort IS NOT NULL THEN CONCAT(N' (port ', @AdminPort, N' is only its local admin connection)')
                            ELSE N'' END,
                       N'. Open SQL Server Configuration Manager > SQL Server Network Configuration > Protocols for ', @ServiceName,
                       N' > TCP/IP: set Enabled to Yes, then on the IP Addresses tab under IPAll set TCP Port to 1433 and clear TCP Dynamic Ports. Then restart SQL Server.'));
END;

INSERT INTO @Report ([Check], Result, Details)
VALUES (N'SQL Server version',
        CASE WHEN @Major BETWEEN 13 AND 16 THEN N'OK' ELSE N'NOTE' END,
        CONCAT(@Release, N' ', @Version,
               CASE WHEN @Major > 16 THEN N'. AWS Transform for SQL Server lists versions up to SQL Server 2022, so 2022 is the safe choice for this practice.' ELSE N'.' END));

INSERT INTO @Report ([Check], Result, Details)
VALUES (N'Connection string for the app', N'INFO',
        CONCAT(N'Server=localhost,', CASE WHEN @TcpEnabled = 1 AND @TcpPort = N'1433' THEN N'1433' ELSE COALESCE(@FirstPort, N'1433') END,
               N';Database=', @DatabaseName, N';User Id=', @AppLogin, N';Password=', @AppPassword, N';Encrypt=True;TrustServerCertificate=True;'));

/* ============================ Summary ============================ */
SET @DbOnline = CASE WHEN EXISTS (SELECT 1 FROM sys.databases WHERE name = @DatabaseName AND state_desc = N'ONLINE') THEN 1 ELSE 0 END;
SET @HasFix = CASE WHEN EXISTS (SELECT 1 FROM @Report WHERE Result IN (N'FIX', N'FAILED')) THEN 1 ELSE 0 END;
SET @Ready = CASE WHEN @DbOnline = 1 AND @HasFix = 0 AND @Restart = 0 THEN 1 ELSE 0 END;
SET @RestartHow = CONCAT(N'Restart SQL Server once: SQL Server Configuration Manager > SQL Server Services > right click SQL Server (',
                         @ServiceName, N') > Restart. Then run this script again.');

IF @DbOnline = 1
    INSERT INTO @Report ([Check], Result, Details)
    VALUES (N'SSMS Object Explorer', N'INFO',
            CONCAT(N'Object Explorer does not update by itself. Right click Databases and choose Refresh to see ', @DatabaseName, N'.'));

INSERT INTO @Report ([Check], Result, Details)
VALUES (N'OVERALL',
        CASE WHEN @Ready = 1 THEN N'READY'
             WHEN @DbOnline = 1 AND @HasFix = 0 THEN N'RESTART'
             ELSE N'NOT READY' END,
        CASE WHEN @DbOnline = 0
                 THEN CONCAT(@DatabaseName, N' was NOT created. The FIX row below gives the reason and what to do.',
                             CASE WHEN @Restart = 1 THEN CONCAT(N' After that: ', @RestartHow) ELSE N'' END)
             WHEN @Ready = 1
                 THEN CONCAT(@DatabaseName, N' is ready. Start the app with: dotnet run --project src/AdventureWorksCrud.Web')
             WHEN @HasFix = 0
                 THEN CONCAT(@DatabaseName, N' is restored and tested, and the server settings are switched on. ', @RestartHow)
             ELSE CONCAT(@DatabaseName, N' exists, but the rows marked FIX or FAILED below need fixing before the app can connect.',
                         CASE WHEN @Restart = 1 THEN CONCAT(N' Then: ', @RestartHow) ELSE N'' END) END);

/* OVERALL first, then the checks in the order they ran. */
SELECT [Check], Result, Details
FROM @Report
ORDER BY CASE WHEN [Check] = N'OVERALL' THEN 0 ELSE 1 END, Seq;

/* The same report as plain text in the Messages tab (and in sqlcmd), OVERALL first. */
DECLARE @OverallSeq int = (SELECT MAX(Seq) FROM @Report), @i int = 1;
SELECT @Line = CONCAT(N'[', Result, N'] ', [Check], N': ', Details) FROM @Report WHERE Seq = @OverallSeq;
PRINT N'';
PRINT @Line;
WHILE @i < @OverallSeq
BEGIN
    SELECT @Line = CONCAT(N'[', Result, N'] ', [Check], N': ', Details) FROM @Report WHERE Seq = @i;
    PRINT @Line;
    SET @i += 1;
END;
PRINT N'';

IF @DbOnline = 0
    RAISERROR(N'%s was NOT created. The [FIX] line above (and the FIX row in the results) gives the reason and what to do.', 16, 1, @DatabaseName);
ELSE IF @HasFix = 1
    RAISERROR(N'%s exists, but some settings need fixing before the app can connect. Read the [FIX] lines above.', 16, 1, @DatabaseName);
ELSE IF @Restart = 1
    /* A plain message, not a red error: the database is fine and only the restart is left. */
    PRINT CONCAT(N'Almost done: ', @DatabaseName, N' is restored and tested. One step left: restart SQL Server ',
                 N'(SQL Server Configuration Manager > SQL Server Services > right click SQL Server (', @ServiceName,
                 N') > Restart), then run this script again.');
ELSE
    PRINT N'All set. Start the app with: dotnet run --project src/AdventureWorksCrud.Web   then open http://localhost:5080';
