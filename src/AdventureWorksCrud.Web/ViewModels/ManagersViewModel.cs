using AdventureWorksCrud.Web.Models;
using Microsoft.AspNetCore.Mvc.Rendering;

namespace AdventureWorksCrud.Web.ViewModels;

public class ManagersViewModel
{
    public int? EmployeeId { get; init; }

    public string? EmployeeName { get; init; }

    public IEnumerable<SelectListItem> Employees { get; init; } = Enumerable.Empty<SelectListItem>();

    public IReadOnlyList<ManagerChainRow> Chain { get; init; } = Array.Empty<ManagerChainRow>();
}
