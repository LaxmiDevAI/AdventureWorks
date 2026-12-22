using System.Globalization;
using AdventureWorksCrud.Web.Data;
using AdventureWorksCrud.Web.Models;
using AdventureWorksCrud.Web.ViewModels;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;

namespace AdventureWorksCrud.Web.Controllers;

/// <summary>Read only reports that use a view (EF Core) and a stored procedure (ADO.NET).</summary>
public class ReportsController : Controller
{
    private readonly AdventureWorksContext _context;
    private readonly ReportRepository _reports;

    public ReportsController(AdventureWorksContext context, ReportRepository reports)
    {
        _context = context;
        _reports = reports;
    }

    // GET: /Reports
    public IActionResult Index() => View();

    // GET: /Reports/SalesPeople
    // EF Core keyless entity mapped to the view Sales.vSalesPerson.
    public async Task<IActionResult> SalesPeople()
    {
        var salesPeople = await _context.SalesPeople
            .OrderByDescending(s => s.SalesYTD)
            .ToListAsync();

        return View(salesPeople);
    }

    // GET: /Reports/Managers?employeeId=212
    // ADO.NET call to the PostgreSQL set-returning function dbo.uspGetEmployeeManagers.
    public async Task<IActionResult> Managers(int? employeeId)
    {
        var employees = await _reports.GetEmployeesAsync();

        var model = new ManagersViewModel
        {
            EmployeeId = employeeId,
            EmployeeName = employees.FirstOrDefault(e => e.BusinessEntityID == employeeId)?.FullName,
            Employees = employees
                .Select(e => new SelectListItem(
                    $"{e.FullName} ({e.JobTitle})",
                    e.BusinessEntityID.ToString(CultureInfo.InvariantCulture),
                    e.BusinessEntityID == employeeId))
                .ToList(),
            Chain = employeeId is null
                ? Array.Empty<ManagerChainRow>()
                : await _reports.GetManagementChainAsync(employeeId.Value)
        };

        return View(model);
    }
}
