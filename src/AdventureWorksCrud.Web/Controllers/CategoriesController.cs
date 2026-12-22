using AdventureWorksCrud.Web.Data;
using AdventureWorksCrud.Web.Infrastructure;
using AdventureWorksCrud.Web.Models;
using AdventureWorksCrud.Web.ViewModels;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AdventureWorksCrud.Web.Controllers;

/// <summary>CRUD for Production.ProductCategory with Entity Framework Core.</summary>
public class CategoriesController : Controller
{
    private readonly AdventureWorksContext _context;
    private readonly ILogger<CategoriesController> _logger;

    public CategoriesController(AdventureWorksContext context, ILogger<CategoriesController> logger)
    {
        _context = context;
        _logger = logger;
    }

    // GET: /Categories
    public async Task<IActionResult> Index()
    {
        var categories = await CategorySummaries().OrderBy(c => c.Name).ToListAsync();
        return View(categories);
    }

    // GET: /Categories/Create
    public IActionResult Create() => View(new ProductCategory());

    // POST: /Categories/Create
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create([Bind(nameof(ProductCategory.Name))] ProductCategory category)
    {
        category.Name = category.Name?.Trim() ?? string.Empty;
        await CheckUniqueNameAsync(category);

        if (ModelState.IsValid)
        {
            try
            {
                _context.ProductCategories.Add(category);
                await _context.SaveChangesAsync();

                TempData[StatusMessage.Success] = $"Category \"{category.Name}\" was created with ID {category.ProductCategoryID}.";
                return RedirectToAction(nameof(Index));
            }
            catch (DbUpdateException ex)
            {
                _logger.LogWarning(ex, "Insert into Production.ProductCategory failed");
                ModelState.AddModelError(string.Empty, SqlErrorMessages.Describe(ex));
            }
        }

        return View(category);
    }

    // GET: /Categories/Edit/5
    public async Task<IActionResult> Edit(int? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var category = await _context.ProductCategories.AsNoTracking().FirstOrDefaultAsync(c => c.ProductCategoryID == id);
        return category is null ? NotFound() : View(category);
    }

    // POST: /Categories/Edit/5
    [HttpPost]
    [ActionName("Edit")]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> EditPost(int id)
    {
        var category = await _context.ProductCategories.FindAsync(id);
        if (category is null)
        {
            return NotFound();
        }

        var bound = await TryUpdateModelAsync(category, string.Empty, c => c.Name);
        category.Name = category.Name?.Trim() ?? string.Empty;
        await CheckUniqueNameAsync(category);

        if (bound && ModelState.IsValid)
        {
            try
            {
                await _context.SaveChangesAsync();

                TempData[StatusMessage.Success] = $"Category \"{category.Name}\" was saved.";
                return RedirectToAction(nameof(Index));
            }
            catch (DbUpdateException ex)
            {
                _logger.LogWarning(ex, "Update of Production.ProductCategory failed for ProductCategoryID {Id}", id);
                ModelState.AddModelError(string.Empty, SqlErrorMessages.Describe(ex));
            }
        }

        return View(category);
    }

    // GET: /Categories/Delete/5
    public async Task<IActionResult> Delete(int? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var summary = await CategorySummaries().FirstOrDefaultAsync(c => c.ProductCategoryID == id);
        return summary is null ? NotFound() : View(summary);
    }

    // POST: /Categories/Delete/5
    // Only the category row is loaded, never its subcategories, so EF cannot cascade anything.
    // If subcategories still use it, the foreign key makes PostgreSQL refuse (SQLSTATE 23503).
    [HttpPost]
    [ActionName("Delete")]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> DeleteConfirmed(int id)
    {
        var category = await _context.ProductCategories.FindAsync(id);
        if (category is null)
        {
            TempData[StatusMessage.Warning] = "That category no longer exists.";
            return RedirectToAction(nameof(Index));
        }

        try
        {
            _context.ProductCategories.Remove(category);
            await _context.SaveChangesAsync();

            TempData[StatusMessage.Success] = $"Category \"{category.Name}\" was deleted.";
            return RedirectToAction(nameof(Index));
        }
        catch (DbUpdateException ex)
        {
            _logger.LogWarning(ex, "Delete from Production.ProductCategory failed for ProductCategoryID {Id}", id);
            TempData[StatusMessage.Error] = SqlErrorMessages.Describe(ex);
            return RedirectToAction(nameof(Delete), new { id });
        }
    }

    private IQueryable<CategoryListItem> CategorySummaries() =>
        _context.ProductCategories
            .AsNoTracking()
            .Select(c => new CategoryListItem
            {
                ProductCategoryID = c.ProductCategoryID,
                Name = c.Name,
                SubcategoryCount = c.Subcategories.Count,
                ProductCount = c.Subcategories.SelectMany(s => s.Products).Count(),
                ModifiedDate = c.ModifiedDate
            });

    /// <summary>Category names are unique (index AK_ProductCategory_Name).</summary>
    private async Task CheckUniqueNameAsync(ProductCategory category)
    {
        if (!string.IsNullOrEmpty(category.Name) &&
            await _context.ProductCategories.AnyAsync(c => c.Name == category.Name && c.ProductCategoryID != category.ProductCategoryID))
        {
            ModelState.AddModelError(nameof(ProductCategory.Name), "Another category already uses this name (unique index AK_ProductCategory_Name).");
        }
    }
}
