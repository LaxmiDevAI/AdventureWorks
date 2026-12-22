using System;
using Microsoft.EntityFrameworkCore.Migrations;
using Npgsql.EntityFrameworkCore.PostgreSQL.Metadata;

#nullable disable

namespace AdventureWorksCrud.Web.Migrations
{
    /// <summary>
    /// Initial PostgreSQL schema for the AdventureWorks CRUD app.
    /// Creates the EF Core mapped Production tables, the tables used only through raw SQL
    /// (HumanResources, Person, Sales and Production.ProductInventory), the view Sales.vSalesPerson and
    /// the functions dbo.ufnGetStock and dbo.uspGetEmployeeManagers (the original hierarchyid column
    /// OrganizationNode is stored here as a text path such as '/1/2/').
    /// </summary>
    public partial class InitialPostgres : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.EnsureSchema(name: "Production");
            migrationBuilder.EnsureSchema(name: "Sales");
            migrationBuilder.EnsureSchema(name: "HumanResources");
            migrationBuilder.EnsureSchema(name: "Person");
            migrationBuilder.EnsureSchema(name: "dbo");

            // ----------------------------------------------------------------------------------------------
            // EF Core mapped tables (Production)
            // ----------------------------------------------------------------------------------------------
            migrationBuilder.CreateTable(
                name: "ProductCategory",
                schema: "Production",
                columns: table => new
                {
                    ProductCategoryID = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    Name = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: false),
                    ModifiedDate = table.Column<DateTime>(type: "timestamp without time zone", nullable: false),
                    rowguid = table.Column<Guid>(type: "uuid", nullable: false, defaultValueSql: "gen_random_uuid()")
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ProductCategory", x => x.ProductCategoryID);
                });

            migrationBuilder.CreateTable(
                name: "ProductModel",
                schema: "Production",
                columns: table => new
                {
                    ProductModelID = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    Name = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: false),
                    rowguid = table.Column<Guid>(type: "uuid", nullable: false, defaultValueSql: "gen_random_uuid()")
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ProductModel", x => x.ProductModelID);
                });

            migrationBuilder.CreateTable(
                name: "UnitMeasure",
                schema: "Production",
                columns: table => new
                {
                    UnitMeasureCode = table.Column<string>(type: "char(3)", maxLength: 3, nullable: false),
                    Name = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_UnitMeasure", x => x.UnitMeasureCode);
                });

            migrationBuilder.CreateTable(
                name: "ProductSubcategory",
                schema: "Production",
                columns: table => new
                {
                    ProductSubcategoryID = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    ProductCategoryID = table.Column<int>(type: "integer", nullable: false),
                    Name = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: false),
                    ModifiedDate = table.Column<DateTime>(type: "timestamp without time zone", nullable: false),
                    rowguid = table.Column<Guid>(type: "uuid", nullable: false, defaultValueSql: "gen_random_uuid()")
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ProductSubcategory", x => x.ProductSubcategoryID);
                    table.ForeignKey(
                        name: "FK_ProductSubcategory_ProductCategory_ProductCategoryID",
                        column: x => x.ProductCategoryID,
                        principalSchema: "Production",
                        principalTable: "ProductCategory",
                        principalColumn: "ProductCategoryID",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "Product",
                schema: "Production",
                columns: table => new
                {
                    ProductID = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    Name = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: false),
                    ProductNumber = table.Column<string>(type: "character varying(25)", maxLength: 25, nullable: false),
                    MakeFlag = table.Column<bool>(type: "boolean", nullable: false),
                    FinishedGoodsFlag = table.Column<bool>(type: "boolean", nullable: false),
                    Color = table.Column<string>(type: "character varying(15)", maxLength: 15, nullable: true),
                    SafetyStockLevel = table.Column<short>(type: "smallint", nullable: false),
                    ReorderPoint = table.Column<short>(type: "smallint", nullable: false),
                    StandardCost = table.Column<decimal>(type: "numeric(19,4)", nullable: false),
                    ListPrice = table.Column<decimal>(type: "numeric(19,4)", nullable: false),
                    Size = table.Column<string>(type: "character varying(5)", maxLength: 5, nullable: true),
                    SizeUnitMeasureCode = table.Column<string>(type: "char(3)", maxLength: 3, nullable: true),
                    WeightUnitMeasureCode = table.Column<string>(type: "char(3)", maxLength: 3, nullable: true),
                    Weight = table.Column<decimal>(type: "decimal(8, 2)", nullable: true),
                    DaysToManufacture = table.Column<int>(type: "integer", nullable: false),
                    ProductLine = table.Column<string>(type: "char(2)", maxLength: 2, nullable: true),
                    Class = table.Column<string>(type: "char(2)", maxLength: 2, nullable: true),
                    Style = table.Column<string>(type: "char(2)", maxLength: 2, nullable: true),
                    ProductSubcategoryID = table.Column<int>(type: "integer", nullable: true),
                    ProductModelID = table.Column<int>(type: "integer", nullable: true),
                    SellStartDate = table.Column<DateTime>(type: "timestamp without time zone", nullable: false),
                    SellEndDate = table.Column<DateTime>(type: "timestamp without time zone", nullable: true),
                    DiscontinuedDate = table.Column<DateTime>(type: "timestamp without time zone", nullable: true),
                    ModifiedDate = table.Column<DateTime>(type: "timestamp without time zone", nullable: false),
                    rowguid = table.Column<Guid>(type: "uuid", nullable: false, defaultValueSql: "gen_random_uuid()")
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Product", x => x.ProductID);
                    table.ForeignKey(
                        name: "FK_Product_ProductModel_ProductModelID",
                        column: x => x.ProductModelID,
                        principalSchema: "Production",
                        principalTable: "ProductModel",
                        principalColumn: "ProductModelID",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_Product_ProductSubcategory_ProductSubcategoryID",
                        column: x => x.ProductSubcategoryID,
                        principalSchema: "Production",
                        principalTable: "ProductSubcategory",
                        principalColumn: "ProductSubcategoryID",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex(
                name: "IX_Product_ProductModelID",
                schema: "Production",
                table: "Product",
                column: "ProductModelID");

            migrationBuilder.CreateIndex(
                name: "IX_Product_ProductSubcategoryID",
                schema: "Production",
                table: "Product",
                column: "ProductSubcategoryID");

            migrationBuilder.CreateIndex(
                name: "IX_ProductSubcategory_ProductCategoryID",
                schema: "Production",
                table: "ProductSubcategory",
                column: "ProductCategoryID");

            // AdventureWorks unique indexes, CHECK constraints and unit-of-measure foreign keys that the app's
            // validation messages refer to (AK_..., CK_...). They are not part of the EF model, so they are plain SQL.
            migrationBuilder.Sql(@"
CREATE UNIQUE INDEX ""AK_ProductCategory_Name"" ON ""Production"".""ProductCategory"" (""Name"");
CREATE UNIQUE INDEX ""AK_ProductSubcategory_Name"" ON ""Production"".""ProductSubcategory"" (""Name"");
CREATE UNIQUE INDEX ""AK_ProductModel_Name"" ON ""Production"".""ProductModel"" (""Name"");
CREATE UNIQUE INDEX ""AK_UnitMeasure_Name"" ON ""Production"".""UnitMeasure"" (""Name"");
CREATE UNIQUE INDEX ""AK_Product_Name"" ON ""Production"".""Product"" (""Name"");
CREATE UNIQUE INDEX ""AK_Product_ProductNumber"" ON ""Production"".""Product"" (""ProductNumber"");

ALTER TABLE ""Production"".""Product""
    ADD CONSTRAINT ""FK_Product_UnitMeasure_SizeUnitMeasureCode""
        FOREIGN KEY (""SizeUnitMeasureCode"") REFERENCES ""Production"".""UnitMeasure"" (""UnitMeasureCode""),
    ADD CONSTRAINT ""FK_Product_UnitMeasure_WeightUnitMeasureCode""
        FOREIGN KEY (""WeightUnitMeasureCode"") REFERENCES ""Production"".""UnitMeasure"" (""UnitMeasureCode""),
    ADD CONSTRAINT ""CK_Product_SafetyStockLevel"" CHECK (""SafetyStockLevel"" > 0),
    ADD CONSTRAINT ""CK_Product_ReorderPoint"" CHECK (""ReorderPoint"" > 0),
    ADD CONSTRAINT ""CK_Product_StandardCost"" CHECK (""StandardCost"" >= 0.00),
    ADD CONSTRAINT ""CK_Product_ListPrice"" CHECK (""ListPrice"" >= 0.00),
    ADD CONSTRAINT ""CK_Product_Weight"" CHECK (""Weight"" > 0.00),
    ADD CONSTRAINT ""CK_Product_DaysToManufacture"" CHECK (""DaysToManufacture"" >= 0),
    ADD CONSTRAINT ""CK_Product_ProductLine"" CHECK (upper(""ProductLine"") IN ('S', 'T', 'M', 'R') OR ""ProductLine"" IS NULL),
    ADD CONSTRAINT ""CK_Product_Class"" CHECK (upper(""Class"") IN ('L', 'M', 'H') OR ""Class"" IS NULL),
    ADD CONSTRAINT ""CK_Product_Style"" CHECK (upper(""Style"") IN ('W', 'M', 'U') OR ""Style"" IS NULL),
    ADD CONSTRAINT ""CK_Product_SellEndDate"" CHECK (""SellEndDate"" >= ""SellStartDate"" OR ""SellEndDate"" IS NULL);
");

            // ----------------------------------------------------------------------------------------------
            // Tables used only through raw SQL (ADO.NET repositories, the view and the functions)
            // ----------------------------------------------------------------------------------------------
            migrationBuilder.Sql(@"
CREATE TABLE ""Person"".""Person"" (
    ""BusinessEntityID"" integer NOT NULL,
    ""PersonType"" char(2) NOT NULL,
    ""NameStyle"" boolean NOT NULL DEFAULT false,
    ""Title"" varchar(8) NULL,
    ""FirstName"" varchar(50) NOT NULL,
    ""MiddleName"" varchar(50) NULL,
    ""LastName"" varchar(50) NOT NULL,
    ""Suffix"" varchar(10) NULL,
    ""EmailPromotion"" integer NOT NULL DEFAULT 0,
    ""rowguid"" uuid NOT NULL DEFAULT gen_random_uuid(),
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_Person_BusinessEntityID"" PRIMARY KEY (""BusinessEntityID""),
    CONSTRAINT ""CK_Person_PersonType"" CHECK (""PersonType"" IS NULL OR upper(""PersonType"") IN ('SC', 'VC', 'IN', 'EM', 'SP', 'GC')),
    CONSTRAINT ""CK_Person_EmailPromotion"" CHECK (""EmailPromotion"" >= 0 AND ""EmailPromotion"" <= 2)
);

CREATE TABLE ""Person"".""EmailAddress"" (
    ""BusinessEntityID"" integer NOT NULL,
    ""EmailAddressID"" integer GENERATED BY DEFAULT AS IDENTITY,
    ""EmailAddress"" varchar(50) NULL,
    ""rowguid"" uuid NOT NULL DEFAULT gen_random_uuid(),
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_EmailAddress_BusinessEntityID_EmailAddressID"" PRIMARY KEY (""BusinessEntityID"", ""EmailAddressID""),
    CONSTRAINT ""FK_EmailAddress_Person_BusinessEntityID"" FOREIGN KEY (""BusinessEntityID"") REFERENCES ""Person"".""Person"" (""BusinessEntityID"")
);

CREATE TABLE ""Person"".""CountryRegion"" (
    ""CountryRegionCode"" varchar(3) NOT NULL,
    ""Name"" varchar(50) NOT NULL,
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_CountryRegion_CountryRegionCode"" PRIMARY KEY (""CountryRegionCode"")
);
CREATE UNIQUE INDEX ""AK_CountryRegion_Name"" ON ""Person"".""CountryRegion"" (""Name"");

CREATE TABLE ""Sales"".""SalesTerritory"" (
    ""TerritoryID"" integer GENERATED BY DEFAULT AS IDENTITY,
    ""Name"" varchar(50) NOT NULL,
    ""CountryRegionCode"" varchar(3) NOT NULL,
    ""Group"" varchar(50) NOT NULL,
    ""SalesYTD"" numeric(19,4) NOT NULL DEFAULT 0.00,
    ""SalesLastYear"" numeric(19,4) NOT NULL DEFAULT 0.00,
    ""CostYTD"" numeric(19,4) NOT NULL DEFAULT 0.00,
    ""CostLastYear"" numeric(19,4) NOT NULL DEFAULT 0.00,
    ""rowguid"" uuid NOT NULL DEFAULT gen_random_uuid(),
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_SalesTerritory_TerritoryID"" PRIMARY KEY (""TerritoryID""),
    CONSTRAINT ""FK_SalesTerritory_CountryRegion_CountryRegionCode"" FOREIGN KEY (""CountryRegionCode"") REFERENCES ""Person"".""CountryRegion"" (""CountryRegionCode"")
);
CREATE UNIQUE INDEX ""AK_SalesTerritory_Name"" ON ""Sales"".""SalesTerritory"" (""Name"");

CREATE TABLE ""Person"".""StateProvince"" (
    ""StateProvinceID"" integer GENERATED BY DEFAULT AS IDENTITY,
    ""StateProvinceCode"" char(3) NOT NULL,
    ""CountryRegionCode"" varchar(3) NOT NULL,
    ""IsOnlyStateProvinceFlag"" boolean NOT NULL DEFAULT true,
    ""Name"" varchar(50) NOT NULL,
    ""TerritoryID"" integer NOT NULL,
    ""rowguid"" uuid NOT NULL DEFAULT gen_random_uuid(),
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_StateProvince_StateProvinceID"" PRIMARY KEY (""StateProvinceID""),
    CONSTRAINT ""FK_StateProvince_CountryRegion_CountryRegionCode"" FOREIGN KEY (""CountryRegionCode"") REFERENCES ""Person"".""CountryRegion"" (""CountryRegionCode""),
    CONSTRAINT ""FK_StateProvince_SalesTerritory_TerritoryID"" FOREIGN KEY (""TerritoryID"") REFERENCES ""Sales"".""SalesTerritory"" (""TerritoryID"")
);

CREATE TABLE ""Person"".""Address"" (
    ""AddressID"" integer GENERATED BY DEFAULT AS IDENTITY,
    ""AddressLine1"" varchar(60) NOT NULL,
    ""AddressLine2"" varchar(60) NULL,
    ""City"" varchar(30) NOT NULL,
    ""StateProvinceID"" integer NOT NULL,
    ""PostalCode"" varchar(15) NOT NULL,
    ""rowguid"" uuid NOT NULL DEFAULT gen_random_uuid(),
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_Address_AddressID"" PRIMARY KEY (""AddressID""),
    CONSTRAINT ""FK_Address_StateProvince_StateProvinceID"" FOREIGN KEY (""StateProvinceID"") REFERENCES ""Person"".""StateProvince"" (""StateProvinceID"")
);

CREATE TABLE ""Person"".""AddressType"" (
    ""AddressTypeID"" integer GENERATED BY DEFAULT AS IDENTITY,
    ""Name"" varchar(50) NOT NULL,
    ""rowguid"" uuid NOT NULL DEFAULT gen_random_uuid(),
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_AddressType_AddressTypeID"" PRIMARY KEY (""AddressTypeID"")
);

CREATE TABLE ""Person"".""BusinessEntityAddress"" (
    ""BusinessEntityID"" integer NOT NULL,
    ""AddressID"" integer NOT NULL,
    ""AddressTypeID"" integer NOT NULL,
    ""rowguid"" uuid NOT NULL DEFAULT gen_random_uuid(),
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_BusinessEntityAddress"" PRIMARY KEY (""BusinessEntityID"", ""AddressID"", ""AddressTypeID""),
    CONSTRAINT ""FK_BusinessEntityAddress_Person_BusinessEntityID"" FOREIGN KEY (""BusinessEntityID"") REFERENCES ""Person"".""Person"" (""BusinessEntityID""),
    CONSTRAINT ""FK_BusinessEntityAddress_Address_AddressID"" FOREIGN KEY (""AddressID"") REFERENCES ""Person"".""Address"" (""AddressID""),
    CONSTRAINT ""FK_BusinessEntityAddress_AddressType_AddressTypeID"" FOREIGN KEY (""AddressTypeID"") REFERENCES ""Person"".""AddressType"" (""AddressTypeID"")
);

-- OrganizationNode replaces the original hierarchyid with its text form ('/' for the root, '/1/2/' below it).
-- OrganizationLevel is the number of path segments, like hierarchyid.GetLevel().
CREATE TABLE ""HumanResources"".""Employee"" (
    ""BusinessEntityID"" integer NOT NULL,
    ""NationalIDNumber"" varchar(15) NOT NULL,
    ""LoginID"" varchar(256) NOT NULL,
    ""OrganizationNode"" varchar(4000) NULL,
    ""OrganizationLevel"" smallint GENERATED ALWAYS AS (
        (length(""OrganizationNode"") - length(replace(""OrganizationNode"", '/', '')) - 1)::smallint) STORED,
    ""JobTitle"" varchar(50) NOT NULL,
    ""BirthDate"" date NOT NULL,
    ""MaritalStatus"" char(1) NOT NULL,
    ""Gender"" char(1) NOT NULL,
    ""HireDate"" date NOT NULL,
    ""SalariedFlag"" boolean NOT NULL DEFAULT true,
    ""VacationHours"" smallint NOT NULL DEFAULT 0,
    ""SickLeaveHours"" smallint NOT NULL DEFAULT 0,
    ""CurrentFlag"" boolean NOT NULL DEFAULT true,
    ""rowguid"" uuid NOT NULL DEFAULT gen_random_uuid(),
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_Employee_BusinessEntityID"" PRIMARY KEY (""BusinessEntityID""),
    CONSTRAINT ""FK_Employee_Person_BusinessEntityID"" FOREIGN KEY (""BusinessEntityID"") REFERENCES ""Person"".""Person"" (""BusinessEntityID""),
    CONSTRAINT ""CK_Employee_OrganizationNode"" CHECK (""OrganizationNode"" IS NULL OR ""OrganizationNode"" ~ '^/([0-9]+(\.[0-9]+)*/)*$'),
    CONSTRAINT ""CK_Employee_MaritalStatus"" CHECK (upper(""MaritalStatus"") IN ('M', 'S')),
    CONSTRAINT ""CK_Employee_Gender"" CHECK (upper(""Gender"") IN ('M', 'F'))
);
CREATE UNIQUE INDEX ""AK_Employee_LoginID"" ON ""HumanResources"".""Employee"" (""LoginID"");
CREATE UNIQUE INDEX ""AK_Employee_NationalIDNumber"" ON ""HumanResources"".""Employee"" (""NationalIDNumber"");
CREATE INDEX ""IX_Employee_OrganizationNode"" ON ""HumanResources"".""Employee"" (""OrganizationNode"");

CREATE TABLE ""HumanResources"".""Department"" (
    ""DepartmentID"" smallint GENERATED BY DEFAULT AS IDENTITY,
    ""Name"" varchar(50) NOT NULL,
    ""GroupName"" varchar(50) NOT NULL,
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_Department_DepartmentID"" PRIMARY KEY (""DepartmentID"")
);
CREATE UNIQUE INDEX ""AK_Department_Name"" ON ""HumanResources"".""Department"" (""Name"");

CREATE TABLE ""HumanResources"".""Shift"" (
    ""ShiftID"" smallint GENERATED BY DEFAULT AS IDENTITY,
    ""Name"" varchar(50) NOT NULL,
    ""StartTime"" time NOT NULL,
    ""EndTime"" time NOT NULL,
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_Shift_ShiftID"" PRIMARY KEY (""ShiftID"")
);
CREATE UNIQUE INDEX ""AK_Shift_Name"" ON ""HumanResources"".""Shift"" (""Name"");

CREATE TABLE ""HumanResources"".""EmployeeDepartmentHistory"" (
    ""BusinessEntityID"" integer NOT NULL,
    ""DepartmentID"" smallint NOT NULL,
    ""ShiftID"" smallint NOT NULL,
    ""StartDate"" date NOT NULL,
    ""EndDate"" date NULL,
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_EmployeeDepartmentHistory"" PRIMARY KEY (""BusinessEntityID"", ""StartDate"", ""DepartmentID"", ""ShiftID""),
    CONSTRAINT ""FK_EmployeeDepartmentHistory_Employee_BusinessEntityID"" FOREIGN KEY (""BusinessEntityID"") REFERENCES ""HumanResources"".""Employee"" (""BusinessEntityID""),
    CONSTRAINT ""FK_EmployeeDepartmentHistory_Department_DepartmentID"" FOREIGN KEY (""DepartmentID"") REFERENCES ""HumanResources"".""Department"" (""DepartmentID""),
    CONSTRAINT ""FK_EmployeeDepartmentHistory_Shift_ShiftID"" FOREIGN KEY (""ShiftID"") REFERENCES ""HumanResources"".""Shift"" (""ShiftID""),
    CONSTRAINT ""CK_EmployeeDepartmentHistory_EndDate"" CHECK (""EndDate"" >= ""StartDate"" OR ""EndDate"" IS NULL)
);
CREATE INDEX ""IX_EmployeeDepartmentHistory_DepartmentID"" ON ""HumanResources"".""EmployeeDepartmentHistory"" (""DepartmentID"");

CREATE TABLE ""Sales"".""SalesPerson"" (
    ""BusinessEntityID"" integer NOT NULL,
    ""TerritoryID"" integer NULL,
    ""SalesQuota"" numeric(19,4) NULL,
    ""Bonus"" numeric(19,4) NOT NULL DEFAULT 0.00,
    ""CommissionPct"" numeric(10,4) NOT NULL DEFAULT 0.00,
    ""SalesYTD"" numeric(19,4) NOT NULL DEFAULT 0.00,
    ""SalesLastYear"" numeric(19,4) NOT NULL DEFAULT 0.00,
    ""rowguid"" uuid NOT NULL DEFAULT gen_random_uuid(),
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_SalesPerson_BusinessEntityID"" PRIMARY KEY (""BusinessEntityID""),
    CONSTRAINT ""FK_SalesPerson_Employee_BusinessEntityID"" FOREIGN KEY (""BusinessEntityID"") REFERENCES ""HumanResources"".""Employee"" (""BusinessEntityID""),
    CONSTRAINT ""FK_SalesPerson_SalesTerritory_TerritoryID"" FOREIGN KEY (""TerritoryID"") REFERENCES ""Sales"".""SalesTerritory"" (""TerritoryID""),
    CONSTRAINT ""CK_SalesPerson_SalesQuota"" CHECK (""SalesQuota"" > 0.00),
    CONSTRAINT ""CK_SalesPerson_Bonus"" CHECK (""Bonus"" >= 0.00),
    CONSTRAINT ""CK_SalesPerson_CommissionPct"" CHECK (""CommissionPct"" >= 0.00),
    CONSTRAINT ""CK_SalesPerson_SalesYTD"" CHECK (""SalesYTD"" >= 0.00),
    CONSTRAINT ""CK_SalesPerson_SalesLastYear"" CHECK (""SalesLastYear"" >= 0.00)
);

CREATE TABLE ""Production"".""Location"" (
    ""LocationID"" smallint GENERATED BY DEFAULT AS IDENTITY,
    ""Name"" varchar(50) NOT NULL,
    ""CostRate"" numeric(10,4) NOT NULL DEFAULT 0.00,
    ""Availability"" numeric(8,2) NOT NULL DEFAULT 0.00,
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_Location_LocationID"" PRIMARY KEY (""LocationID"")
);
CREATE UNIQUE INDEX ""AK_Location_Name"" ON ""Production"".""Location"" (""Name"");

CREATE TABLE ""Production"".""ProductInventory"" (
    ""ProductID"" integer NOT NULL,
    ""LocationID"" smallint NOT NULL,
    ""Shelf"" varchar(10) NOT NULL,
    ""Bin"" smallint NOT NULL,
    ""Quantity"" smallint NOT NULL DEFAULT 0,
    ""rowguid"" uuid NOT NULL DEFAULT gen_random_uuid(),
    ""ModifiedDate"" timestamp without time zone NOT NULL DEFAULT LOCALTIMESTAMP,
    CONSTRAINT ""PK_ProductInventory_ProductID_LocationID"" PRIMARY KEY (""ProductID"", ""LocationID""),
    CONSTRAINT ""FK_ProductInventory_Product_ProductID"" FOREIGN KEY (""ProductID"") REFERENCES ""Production"".""Product"" (""ProductID""),
    CONSTRAINT ""FK_ProductInventory_Location_LocationID"" FOREIGN KEY (""LocationID"") REFERENCES ""Production"".""Location"" (""LocationID""),
    CONSTRAINT ""CK_ProductInventory_Bin"" CHECK (""Bin"" BETWEEN 0 AND 100)
);
");

            // ----------------------------------------------------------------------------------------------
            // View Sales.vSalesPerson (EF Core keyless entity SalesPersonSummary)
            // ----------------------------------------------------------------------------------------------
            migrationBuilder.Sql(@"
CREATE OR REPLACE VIEW ""Sales"".""vSalesPerson"" AS
SELECT s.""BusinessEntityID"",
       p.""Title"",
       p.""FirstName"",
       p.""MiddleName"",
       p.""LastName"",
       p.""Suffix"",
       e.""JobTitle"",
       ea.""EmailAddress"",
       p.""EmailPromotion"",
       a.""AddressLine1"",
       a.""AddressLine2"",
       a.""City"",
       sp.""Name"" AS ""StateProvinceName"",
       a.""PostalCode"",
       cr.""Name"" AS ""CountryRegionName"",
       st.""Name"" AS ""TerritoryName"",
       st.""Group"" AS ""TerritoryGroup"",
       s.""SalesQuota"",
       s.""SalesYTD"",
       s.""SalesLastYear""
FROM ""Sales"".""SalesPerson"" AS s
INNER JOIN ""HumanResources"".""Employee"" AS e ON e.""BusinessEntityID"" = s.""BusinessEntityID""
INNER JOIN ""Person"".""Person"" AS p ON p.""BusinessEntityID"" = s.""BusinessEntityID""
INNER JOIN ""Person"".""BusinessEntityAddress"" AS bea ON bea.""BusinessEntityID"" = s.""BusinessEntityID""
INNER JOIN ""Person"".""Address"" AS a ON a.""AddressID"" = bea.""AddressID""
INNER JOIN ""Person"".""StateProvince"" AS sp ON sp.""StateProvinceID"" = a.""StateProvinceID""
INNER JOIN ""Person"".""CountryRegion"" AS cr ON cr.""CountryRegionCode"" = sp.""CountryRegionCode""
LEFT OUTER JOIN ""Sales"".""SalesTerritory"" AS st ON st.""TerritoryID"" = s.""TerritoryID""
LEFT OUTER JOIN ""Person"".""EmailAddress"" AS ea ON ea.""BusinessEntityID"" = p.""BusinessEntityID"";
");

            // ----------------------------------------------------------------------------------------------
            // Function dbo.ufnGetStock: quantity in stock at the main production location (LocationID 6).
            // ----------------------------------------------------------------------------------------------
            migrationBuilder.Sql(@"
CREATE OR REPLACE FUNCTION ""dbo"".""ufnGetStock""(integer)
RETURNS integer
LANGUAGE sql
STABLE
AS $function$
    SELECT COALESCE(SUM(pi.""Quantity""), 0)::integer
    FROM ""Production"".""ProductInventory"" AS pi
    WHERE pi.""ProductID"" = $1
      AND pi.""LocationID"" = 6;  -- Only look at inventory in the misc storage
$function$;
");

            // ----------------------------------------------------------------------------------------------
            // Function dbo.uspGetEmployeeManagers: the management chain of an employee.
            // Replaces the hierarchyid GetAncestor(1)/ToString() logic: the manager's node is the text path with
            // its last segment removed ('/1/2/' -> '/1/'); the root '/' (or NULL) has no manager.
            // ----------------------------------------------------------------------------------------------
            migrationBuilder.Sql(@"
CREATE OR REPLACE FUNCTION ""dbo"".""uspGetEmployeeManagers""(integer)
RETURNS TABLE (
    ""RecursionLevel"" integer,
    ""BusinessEntityID"" integer,
    ""FirstName"" character varying,
    ""LastName"" character varying,
    ""OrganizationNode"" text,
    ""ManagerFirstName"" character varying,
    ""ManagerLastName"" character varying
)
LANGUAGE sql
STABLE
AS $function$
    WITH RECURSIVE emp_cte (""BusinessEntityID"", ""OrganizationNode"", ""ParentNode"", ""FirstName"", ""LastName"", ""JobTitle"", ""RecursionLevel"") AS (
        -- Get the initial employee
        SELECT e.""BusinessEntityID"",
               e.""OrganizationNode""::text,
               CASE WHEN e.""OrganizationNode"" IS NULL OR e.""OrganizationNode"" = '/' THEN NULL
                    ELSE regexp_replace(e.""OrganizationNode"", '[^/]+/$', '') END,
               p.""FirstName""::character varying,
               p.""LastName""::character varying,
               e.""JobTitle""::character varying,
               0
        FROM ""HumanResources"".""Employee"" AS e
        INNER JOIN ""Person"".""Person"" AS p ON p.""BusinessEntityID"" = e.""BusinessEntityID""
        WHERE e.""BusinessEntityID"" = $1
        UNION ALL
        -- Join the recursive member to the anchor: the manager is the employee whose node is the parent path
        SELECT e.""BusinessEntityID"",
               e.""OrganizationNode""::text,
               CASE WHEN e.""OrganizationNode"" IS NULL OR e.""OrganizationNode"" = '/' THEN NULL
                    ELSE regexp_replace(e.""OrganizationNode"", '[^/]+/$', '') END,
               p.""FirstName""::character varying,
               p.""LastName""::character varying,
               e.""JobTitle""::character varying,
               c.""RecursionLevel"" + 1
        FROM ""HumanResources"".""Employee"" AS e
        INNER JOIN emp_cte AS c ON e.""OrganizationNode"" = c.""ParentNode""
        INNER JOIN ""Person"".""Person"" AS p ON p.""BusinessEntityID"" = e.""BusinessEntityID""
    )
    -- Join back to Employee to return the manager name
    SELECT c.""RecursionLevel"",
           c.""BusinessEntityID"",
           c.""FirstName"",
           c.""LastName"",
           c.""OrganizationNode"",
           p.""FirstName""::character varying AS ""ManagerFirstName"",
           p.""LastName""::character varying AS ""ManagerLastName""
    FROM emp_cte AS c
    INNER JOIN ""HumanResources"".""Employee"" AS e ON e.""OrganizationNode"" = c.""ParentNode""
    INNER JOIN ""Person"".""Person"" AS p ON p.""BusinessEntityID"" = e.""BusinessEntityID""
    ORDER BY c.""RecursionLevel"", c.""OrganizationNode"";
$function$;
");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.Sql(@"DROP FUNCTION IF EXISTS ""dbo"".""uspGetEmployeeManagers""(integer);");
            migrationBuilder.Sql(@"DROP FUNCTION IF EXISTS ""dbo"".""ufnGetStock""(integer);");
            migrationBuilder.Sql(@"DROP VIEW IF EXISTS ""Sales"".""vSalesPerson"";");

            migrationBuilder.Sql(@"
DROP TABLE IF EXISTS ""Production"".""ProductInventory"";
DROP TABLE IF EXISTS ""Production"".""Location"";
DROP TABLE IF EXISTS ""Sales"".""SalesPerson"";
DROP TABLE IF EXISTS ""HumanResources"".""EmployeeDepartmentHistory"";
DROP TABLE IF EXISTS ""HumanResources"".""Shift"";
DROP TABLE IF EXISTS ""HumanResources"".""Department"";
DROP TABLE IF EXISTS ""HumanResources"".""Employee"";
DROP TABLE IF EXISTS ""Person"".""BusinessEntityAddress"";
DROP TABLE IF EXISTS ""Person"".""AddressType"";
DROP TABLE IF EXISTS ""Person"".""Address"";
DROP TABLE IF EXISTS ""Person"".""StateProvince"";
DROP TABLE IF EXISTS ""Sales"".""SalesTerritory"";
DROP TABLE IF EXISTS ""Person"".""CountryRegion"";
DROP TABLE IF EXISTS ""Person"".""EmailAddress"";
DROP TABLE IF EXISTS ""Person"".""Person"";
");

            migrationBuilder.DropTable(
                name: "Product",
                schema: "Production");

            migrationBuilder.DropTable(
                name: "ProductSubcategory",
                schema: "Production");

            migrationBuilder.DropTable(
                name: "UnitMeasure",
                schema: "Production");

            migrationBuilder.DropTable(
                name: "ProductModel",
                schema: "Production");

            migrationBuilder.DropTable(
                name: "ProductCategory",
                schema: "Production");

            migrationBuilder.Sql(@"
DROP SCHEMA IF EXISTS ""dbo"";
DROP SCHEMA IF EXISTS ""Person"";
DROP SCHEMA IF EXISTS ""HumanResources"";
DROP SCHEMA IF EXISTS ""Sales"";
DROP SCHEMA IF EXISTS ""Production"";
");
        }
    }
}
