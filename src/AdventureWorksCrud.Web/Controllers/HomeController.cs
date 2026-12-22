using System.Data.Common;
using System.Diagnostics;
using System.Runtime.InteropServices;
using AdventureWorksCrud.Web.Data;
using AdventureWorksCrud.Web.Models;
using AdventureWorksCrud.Web.ViewModels;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AdventureWorksCrud.Web.Controllers;

public class HomeController : Controller
{
    private readonly AdventureWorksContext _context;
    private readonly DepartmentRepository _departments;
    private readonly ILogger<HomeController> _logger;

    public HomeController(AdventureWorksContext context, DepartmentRepository departments, ILogger<HomeController> logger)
    {
        _context = context;
        _departments = departments;
        _logger = logger;
    }

    /// <summary>Dashboard and connection check: shows exactly which server, database, provider and runtime the app is using.</summary>
    public async Task<IActionResult> Index()
    {
        var model = new HomeViewModel
        {
            ProviderName = _context.Database.ProviderName ?? "(unknown)",
            Runtime = RuntimeInformation.FrameworkDescription
        };

        try
        {
            var connection = _context.Database.GetDbConnection();
            model.DataSource = connection.DataSource;
            model.DatabaseName = connection.Database;

            // EF Core raw SQL returning a scalar: the column has to be called Value.
            // version() returns the PostgreSQL server version, e.g. "PostgreSQL 16.4 on x86_64-pc-linux-gnu, ...".
            var version = await _context.Database
                .SqlQuery<string>($"SELECT version() AS \"Value\"")
                .SingleAsync();
            model.ServerVersion = version.Split('\n')[0].Trim();

            model.ProductCount = await _context.Products.CountAsync();
            model.CategoryCount = await _context.ProductCategories.CountAsync();
            model.SubcategoryCount = await _context.ProductSubcategories.CountAsync();
            model.DepartmentCount = await _departments.CountAsync();
            model.Connected = true;
        }
        catch (Exception ex) when (ex is DbException or InvalidOperationException)
        {
            _logger.LogError(ex, "Could not query the AdventureWorks database");
            model.ConnectionError = ex.GetBaseException().Message;
        }

        return View(model);
    }

    [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
    public IActionResult Error()
    {
        return View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });
    }
}
