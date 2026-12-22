using AdventureWorksCrud.Web.Models;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Storage.ValueConversion;

namespace AdventureWorksCrud.Web.Data;

/// <summary>
/// EF Core context (PostgreSQL, Npgsql provider) for the part of AdventureWorks that this app uses.
/// The schema is the AWS Transform conversion (database/postgresql/01-deploy-schema.sql), not the EF Core migrations
/// in Migrations/ (InitialPostgres, kept for reference only: do not run "dotnet ef database update" against it).
/// Table and column names are mapped to the converted lowercase adventureworks2022_* names in OnModelCreating.
/// Classes are mapped onto the tables with attributes ([Table], [Column], [Key], ...);
/// only the settings that attributes cannot express are in OnModelCreating.
/// The connection string is built by <see cref="ConnectionStringFactory"/>.
/// </summary>
public class AdventureWorksContext : DbContext
{
    private const string RowGuidColumn = "rowguid";

    /// <summary>Schema prefix used by the AWS Transform conversion (custom rules: schema_mappings).</summary>
    public const string SchemaPrefix = "adventureworks2022_";

    private static readonly BoolToZeroOneConverter<decimal> FlagConverter = new();

    public AdventureWorksContext(DbContextOptions<AdventureWorksContext> options)
        : base(options)
    {
    }

    public DbSet<Product> Products => Set<Product>();

    public DbSet<ProductCategory> ProductCategories => Set<ProductCategory>();

    public DbSet<ProductSubcategory> ProductSubcategories => Set<ProductSubcategory>();

    public DbSet<ProductModel> ProductModels => Set<ProductModel>();

    public DbSet<UnitMeasure> UnitMeasures => Set<UnitMeasure>();

    /// <summary>The view Sales.vSalesPerson (read only).</summary>
    public DbSet<SalesPersonSummary> SalesPeople => Set<SalesPersonSummary>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        // A view has no primary key, so the entity is keyless and never tracked.
        modelBuilder.Entity<SalesPersonSummary>(entity =>
        {
            entity.HasNoKey();
            entity.ToView("vSalesPerson", "Sales");
        });

        // AdventureWorks tables carry a rowguid column. The classes do not expose it, so it is a shadow
        // property: a PostgreSQL uuid that the database fills with gen_random_uuid() on insert.
        modelBuilder.Entity<Product>().Property<Guid>(RowGuidColumn)
            .HasColumnType("uuid").HasDefaultValueSql("gen_random_uuid()");
        modelBuilder.Entity<ProductCategory>().Property<Guid>(RowGuidColumn)
            .HasColumnType("uuid").HasDefaultValueSql("gen_random_uuid()");
        modelBuilder.Entity<ProductSubcategory>().Property<Guid>(RowGuidColumn)
            .HasColumnType("uuid").HasDefaultValueSql("gen_random_uuid()");
        modelBuilder.Entity<ProductModel>().Property<Guid>(RowGuidColumn)
            .HasColumnType("uuid").HasDefaultValueSql("gen_random_uuid()");

        // The AWS Transform PostgreSQL schema: Production.Product became adventureworks2022_production.product and
        // every column name is lowercase. The classes and their [Table]/[Column] attributes keep the original
        // SQL Server names; this convention maps them onto the converted names.
        foreach (var entityType in modelBuilder.Model.GetEntityTypes())
        {
            var schema = entityType.GetSchema() ?? entityType.GetViewSchema() ?? "dbo";
            var mappedSchema = SchemaPrefix + schema.ToLowerInvariant();
            if (entityType.GetViewName() is { } viewName)
            {
                entityType.SetViewName(viewName.ToLowerInvariant());
                entityType.SetViewSchema(mappedSchema);
            }
            else if (entityType.GetTableName() is { } tableName)
            {
                entityType.SetTableName(tableName.ToLowerInvariant());
                entityType.SetSchema(mappedSchema);
            }

            foreach (var property in entityType.GetProperties())
            {
                property.SetColumnName(property.GetColumnName().ToLowerInvariant());

                // The converted schema stores nchar/nvarchar columns (except the Name domain) as CITEXT.
                if (property.GetColumnType() is { } columnType && columnType.StartsWith("char(", StringComparison.Ordinal))
                {
                    property.SetColumnType("citext");
                }
            }
        }

        modelBuilder.Entity<Product>(entity =>
        {
            entity.Property(p => p.Name).HasColumnType("varchar(50)");
            entity.Property(p => p.ProductNumber).HasColumnType("citext");
            entity.Property(p => p.Color).HasColumnType("citext");
            entity.Property(p => p.Size).HasColumnType("citext");

            // bit became the domain adventureworks2022_dbo.flag (NUMERIC(1,0), 0 or 1).
            entity.Property(p => p.MakeFlag).HasConversion(FlagConverter).HasColumnType("numeric(1,0)");
            entity.Property(p => p.FinishedGoodsFlag).HasConversion(FlagConverter).HasColumnType("numeric(1,0)");
        });

        // Never let EF delete or null out related rows on its own. The foreign keys in
        // AdventureWorks have no ON DELETE CASCADE, so PostgreSQL decides (SQLSTATE 23503) and the app shows its error.
        foreach (var foreignKey in modelBuilder.Model.GetEntityTypes().SelectMany(type => type.GetForeignKeys()))
        {
            foreignKey.DeleteBehavior = DeleteBehavior.Restrict;
        }
    }

    public override int SaveChanges(bool acceptAllChangesOnSuccess)
    {
        StampModifiedDate();
        return base.SaveChanges(acceptAllChangesOnSuccess);
    }

    public override Task<int> SaveChangesAsync(bool acceptAllChangesOnSuccess, CancellationToken cancellationToken = default)
    {
        StampModifiedDate();
        return base.SaveChangesAsync(acceptAllChangesOnSuccess, cancellationToken);
    }

    /// <summary>
    /// The original AdventureWorks procedures stamp ModifiedDate with the current local time on every change. Do the same here.
    /// The columns are "timestamp without time zone", which Npgsql writes from DateTime values of Kind Local or
    /// Unspecified (timestamptz would reject Kind=Local), so DateTime.Now is stored as-is.
    /// </summary>
    private void StampModifiedDate()
    {
        var now = DateTime.SpecifyKind(DateTime.Now, DateTimeKind.Unspecified);
        foreach (var entry in ChangeTracker.Entries<IHasModifiedDate>())
        {
            if (entry.State is EntityState.Added or EntityState.Modified)
            {
                entry.Entity.ModifiedDate = now;
            }
        }
    }
}
