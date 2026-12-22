using AdventureWorksCrud.Web.Data;
using AdventureWorksCrud.Web.Infrastructure;
using AdventureWorksCrud.Web.Models;
using Microsoft.AspNetCore.Mvc;
using Npgsql;

namespace AdventureWorksCrud.Web.Controllers;

/// <summary>CRUD for HumanResources.Department with plain ADO.NET (see Data/DepartmentRepository.cs).</summary>
public class DepartmentsController : Controller
{
    private readonly DepartmentRepository _departments;
    private readonly ILogger<DepartmentsController> _logger;

    public DepartmentsController(DepartmentRepository departments, ILogger<DepartmentsController> logger)
    {
        _departments = departments;
        _logger = logger;
    }

    // GET: /Departments?search=sales
    public async Task<IActionResult> Index(string? search)
    {
        ViewData["Search"] = search;
        return View(await _departments.GetAllAsync(search));
    }

    // GET: /Departments/Create
    public async Task<IActionResult> Create()
    {
        ViewData["GroupNames"] = await _departments.GetGroupNamesAsync();
        return View(new Department());
    }

    // POST: /Departments/Create
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create([Bind("Name,GroupName")] Department department)
    {
        Clean(department);
        if (ModelState.IsValid && await _departments.NameExistsAsync(department.Name, null))
        {
            ModelState.AddModelError(nameof(Department.Name), "Another department already uses this name (unique index AK_Department_Name).");
        }

        if (ModelState.IsValid)
        {
            try
            {
                var newId = await _departments.CreateAsync(department);
                TempData[StatusMessage.Success] = $"Department \"{department.Name}\" was created with ID {newId}.";
                return RedirectToAction(nameof(Index));
            }
            catch (NpgsqlException ex)
            {
                _logger.LogWarning(ex, "Insert into HumanResources.Department failed");
                ModelState.AddModelError(string.Empty, SqlErrorMessages.Describe(ex));
            }
        }

        ViewData["GroupNames"] = await _departments.GetGroupNamesAsync();
        return View(department);
    }

    // GET: /Departments/Edit/5
    public async Task<IActionResult> Edit(short? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var department = await _departments.GetByIdAsync(id.Value);
        if (department is null)
        {
            return NotFound();
        }

        ViewData["GroupNames"] = await _departments.GetGroupNamesAsync();
        return View(department);
    }

    // POST: /Departments/Edit/5
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Edit(short id, [Bind("Name,GroupName")] Department department)
    {
        department.DepartmentID = id;
        Clean(department);
        if (ModelState.IsValid && await _departments.NameExistsAsync(department.Name, id))
        {
            ModelState.AddModelError(nameof(Department.Name), "Another department already uses this name (unique index AK_Department_Name).");
        }

        if (ModelState.IsValid)
        {
            try
            {
                if (!await _departments.UpdateAsync(department))
                {
                    TempData[StatusMessage.Warning] = "That department no longer exists.";
                    return RedirectToAction(nameof(Index));
                }

                TempData[StatusMessage.Success] = $"Department \"{department.Name}\" was saved.";
                return RedirectToAction(nameof(Index));
            }
            catch (NpgsqlException ex)
            {
                _logger.LogWarning(ex, "Update of HumanResources.Department failed for DepartmentID {Id}", id);
                ModelState.AddModelError(string.Empty, SqlErrorMessages.Describe(ex));
            }
        }

        ViewData["GroupNames"] = await _departments.GetGroupNamesAsync();
        return View(department);
    }

    // GET: /Departments/Delete/5
    public async Task<IActionResult> Delete(short? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var department = await _departments.GetByIdAsync(id.Value);
        return department is null ? NotFound() : View(department);
    }

    // POST: /Departments/Delete/5
    // The 16 original departments are referenced by HumanResources.EmployeeDepartmentHistory,
    // so PostgreSQL refuses to delete them (SQLSTATE 23503). Departments you created delete fine.
    [HttpPost]
    [ActionName("Delete")]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> DeleteConfirmed(short id)
    {
        try
        {
            if (await _departments.DeleteAsync(id))
            {
                TempData[StatusMessage.Success] = $"Department {id} was deleted.";
            }
            else
            {
                TempData[StatusMessage.Warning] = "That department no longer exists.";
            }

            return RedirectToAction(nameof(Index));
        }
        catch (NpgsqlException ex)
        {
            _logger.LogWarning(ex, "Delete from HumanResources.Department failed for DepartmentID {Id}", id);
            TempData[StatusMessage.Error] = SqlErrorMessages.Describe(ex);
            return RedirectToAction(nameof(Delete), new { id });
        }
    }

    private static void Clean(Department department)
    {
        department.Name = department.Name?.Trim() ?? string.Empty;
        department.GroupName = department.GroupName?.Trim() ?? string.Empty;
    }
}
