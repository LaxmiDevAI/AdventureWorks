using System.Globalization;
using AdventureWorksCrud.Web.Data;
using Microsoft.EntityFrameworkCore;

var builder = WebApplication.CreateBuilder(args);

// Parse numbers and dates the same way on every laptop, whatever its regional settings are
// (HTML number and date inputs always post "1234.56" and "2026-12-08").
CultureInfo.DefaultThreadCurrentCulture = CultureInfo.InvariantCulture;
CultureInfo.DefaultThreadCurrentUICulture = CultureInfo.InvariantCulture;

// Same rule as the repositories (see Data/ConnectionStringFactory.cs): the base connection string comes
// from appsettings.json and the password is overridden from AdventureWorks:DbPassword (user secrets)
// or ADVENTUREWORKS_DB_PASSWORD.
var connectionString = ConnectionStringFactory.Build(builder.Configuration);

builder.Services.AddControllersWithViews();

// Entity Framework Core (PostgreSQL provider, Npgsql):
// Products, Categories, Subcategories, the Sales.vSalesPerson view and the dbo.ufnGetStock function.
builder.Services.AddDbContext<AdventureWorksContext>(options =>
    options.UseNpgsql(connectionString));

// Plain ADO.NET (Npgsql) with hand written PostgreSQL SQL:
// Departments CRUD and the dbo.uspGetEmployeeManagers set-returning function.
builder.Services.AddScoped<DepartmentRepository>();
builder.Services.AddScoped<ReportRepository>();

var app = builder.Build();

if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    app.UseHsts();
}

app.UseHttpsRedirection();
app.UseStaticFiles();

app.UseRouting();

app.UseAuthorization();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run();
