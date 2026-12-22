using AdventureWorksCrud.Web.Data;
using AdventureWorksCrud.Web.Infrastructure;
using AdventureWorksCrud.Web.Models;
using AdventureWorksCrud.Web.ViewModels;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;

namespace AdventureWorksCrud.Web.Controllers;

/// <summary>CRUD for Production.ProductSubcategory with Entity Framework Core.</summary>
public class SubcategoriesController : Controller
{
    private readonly AdventureWorksContext _context;
    private readonly ILogger<SubcategoriesController> _logger;

    public SubcategoriesController(AdventureWorksContext context, ILogger<SubcategoriesController> logger)
    {
        _context = context;
        _logger = logger;
    }

    // GET: /Subcategories?categoryId=1
    public async Task<IActionResult> Index(int? categoryId)
    {
        var query = SubcategorySummaries();
        if (categoryId is not null)
        {
            query = query.Where(s => s.ProductCategoryID == categoryId);
        }

        var model = new SubcategoryIndexViewModel
        {
            Subcategories = await query.OrderBy(s => s.CategoryName).ThenBy(s => s.Name).ToListAsync(),
            CategoryId = categoryId,
            Categories = await CategoryOptionsAsync(categoryId)
        };

        return View(model);
    }

    // GET: /Subcategories/Create?categoryId=1
    public async Task<IActionResult> Create(int? categoryId)
    {
        ViewData["Categories"] = await CategoryOptionsAsync(categoryId);
        return View(new ProductSubcategory { ProductCategoryID = categoryId ?? 0 });
    }

    // POST: /Subcategories/Create
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create([Bind("ProductCategoryID,Name")] ProductSubcategory subcategory)
    {
        subcategory.Name = subcategory.Name?.Trim() ?? string.Empty;
        await CheckUniqueNameAsync(subcategory);

        if (ModelState.IsValid)
        {
            try
            {
                _context.ProductSubcategories.Add(subcategory);
                await _context.SaveChangesAsync();

                TempData[StatusMessage.Success] = $"Subcategory \"{subcategory.Name}\" was created with ID {subcategory.ProductSubcategoryID}.";
                return RedirectToAction(nameof(Index), new { categoryId = subcategory.ProductCategoryID });
            }
            catch (DbUpdateException ex)
            {
                _logger.LogWarning(ex, "Insert into Production.ProductSubcategory failed");
                ModelState.AddModelError(string.Empty, SqlErrorMessages.Describe(ex));
            }
        }

        ViewData["Categories"] = await CategoryOptionsAsync(subcategory.ProductCategoryID);
        return View(subcategory);
    }

    // GET: /Subcategories/Edit/5
    public async Task<IActionResult> Edit(int? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var subcategory = await _context.ProductSubcategories.AsNoTracking().FirstOrDefaultAsync(s => s.ProductSubcategoryID == id);
        if (subcategory is null)
        {
            return NotFound();
        }

        ViewData["Categories"] = await CategoryOptionsAsync(subcategory.ProductCategoryID);
        return View(subcategory);
    }

    // POST: /Subcategories/Edit/5
    [HttpPost]
    [ActionName("Edit")]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> EditPost(int id)
    {
        var subcategory = await _context.ProductSubcategories.FindAsync(id);
        if (subcategory is null)
        {
            return NotFound();
        }

        var bound = await TryUpdateModelAsync(subcategory, string.Empty, s => s.ProductCategoryID, s => s.Name);
        subcategory.Name = subcategory.Name?.Trim() ?? string.Empty;
        await CheckUniqueNameAsync(subcategory);

        if (bound && ModelState.IsValid)
        {
            try
            {
                await _context.SaveChangesAsync();

                TempData[StatusMessage.Success] = $"Subcategory \"{subcategory.Name}\" was saved.";
                return RedirectToAction(nameof(Index), new { categoryId = subcategory.ProductCategoryID });
            }
            catch (DbUpdateException ex)
            {
                _logger.LogWarning(ex, "Update of Production.ProductSubcategory failed for ProductSubcategoryID {Id}", id);
                ModelState.AddModelError(string.Empty, SqlErrorMessages.Describe(ex));
            }
        }

        ViewData["Categories"] = await CategoryOptionsAsync(subcategory.ProductCategoryID);
        return View(subcategory);
    }

    // GET: /Subcategories/Delete/5
    public async Task<IActionResult> Delete(int? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var summary = await SubcategorySummaries().FirstOrDefaultAsync(s => s.ProductSubcategoryID == id);
        return summary is null ? NotFound() : View(summary);
    }

    // POST: /Subcategories/Delete/5
    [HttpPost]
    [ActionName("Delete")]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> DeleteConfirmed(int id)
    {
        var subcategory = await _context.ProductSubcategories.FindAsync(id);
        if (subcategory is null)
        {
            TempData[StatusMessage.Warning] = "That subcategory no longer exists.";
            return RedirectToAction(nameof(Index));
        }

        try
        {
            _context.ProductSubcategories.Remove(subcategory);
            await _context.SaveChangesAsync();

            TempData[StatusMessage.Success] = $"Subcategory \"{subcategory.Name}\" was deleted.";
            return RedirectToAction(nameof(Index), new { categoryId = subcategory.ProductCategoryID });
        }
        catch (DbUpdateException ex)
        {
            _logger.LogWarning(ex, "Delete from Production.ProductSubcategory failed for ProductSubcategoryID {Id}", id);
            TempData[StatusMessage.Error] = SqlErrorMessages.Describe(ex);
            return RedirectToAction(nameof(Delete), new { id });
        }
    }

    private IQueryable<SubcategoryListItem> SubcategorySummaries() =>
        _context.ProductSubcategories
            .AsNoTracking()
            .Select(s => new SubcategoryListItem
            {
                ProductSubcategoryID = s.ProductSubcategoryID,
                Name = s.Name,
                ProductCategoryID = s.ProductCategoryID,
                CategoryName = s.ProductCategory!.Name,
                ProductCount = s.Products.Count,
                ModifiedDate = s.ModifiedDate
            });

    private async Task<List<SelectListItem>> CategoryOptionsAsync(int? selectedId)
    {
        var categories = await _context.ProductCategories.AsNoTracking().OrderBy(c => c.Name).ToListAsync();
        return categories
            .Select(c => new SelectListItem(c.Name, c.ProductCategoryID.ToString(System.Globalization.CultureInfo.InvariantCulture), c.ProductCategoryID == selectedId))
            .ToList();
    }

    /// <summary>Subcategory names are unique across all categories (index AK_ProductSubcategory_Name).</summary>
    private async Task CheckUniqueNameAsync(ProductSubcategory subcategory)
    {
        if (!string.IsNullOrEmpty(subcategory.Name) &&
            await _context.ProductSubcategories.AnyAsync(s => s.Name == subcategory.Name && s.ProductSubcategoryID != subcategory.ProductSubcategoryID))
        {
            ModelState.AddModelError(nameof(ProductSubcategory.Name), "Another subcategory already uses this name (unique index AK_ProductSubcategory_Name).");
        }
    }
}
