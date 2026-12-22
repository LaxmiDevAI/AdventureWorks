using System.Globalization;
using AdventureWorksCrud.Web.Data;
using AdventureWorksCrud.Web.Infrastructure;
using AdventureWorksCrud.Web.Models;
using AdventureWorksCrud.Web.ViewModels;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;

namespace AdventureWorksCrud.Web.Controllers;

/// <summary>CRUD for Production.Product with Entity Framework Core.</summary>
public class ProductsController : Controller
{
    private const int PageSize = 20;

    private const string EditableFields =
        "Name,ProductNumber,MakeFlag,FinishedGoodsFlag,Color,SafetyStockLevel,ReorderPoint,StandardCost,ListPrice," +
        "Size,SizeUnitMeasureCode,WeightUnitMeasureCode,Weight,DaysToManufacture,ProductLine,Class,Style," +
        "ProductSubcategoryID,ProductModelID,SellStartDate,SellEndDate,DiscontinuedDate";

    private readonly AdventureWorksContext _context;
    private readonly ILogger<ProductsController> _logger;

    public ProductsController(AdventureWorksContext context, ILogger<ProductsController> logger)
    {
        _context = context;
        _logger = logger;
    }

    // GET: /Products?search=road&categoryId=1&sort=price&page=2
    public async Task<IActionResult> Index(string? search, int? categoryId, string? sort, int page = 1)
    {
        var query = _context.Products.AsNoTracking();

        if (!string.IsNullOrWhiteSpace(search))
        {
            // ILIKE keeps the search case-insensitive on PostgreSQL. % and _ in the user's text are escaped
            // (with the default escape character \) so they are matched literally.
            var pattern = "%" + EscapeLikePattern(search.Trim()) + "%";
            query = query.Where(p => EF.Functions.ILike(p.Name, pattern) || EF.Functions.ILike(p.ProductNumber, pattern));
        }

        if (categoryId is not null)
        {
            query = query.Where(p => p.ProductSubcategory != null && p.ProductSubcategory.ProductCategoryID == categoryId);
        }

        query = sort switch
        {
            "name_desc" => query.OrderByDescending(p => p.Name),
            "number" => query.OrderBy(p => p.ProductNumber),
            "price" => query.OrderBy(p => p.ListPrice).ThenBy(p => p.Name),
            "price_desc" => query.OrderByDescending(p => p.ListPrice).ThenBy(p => p.Name),
            "modified_desc" => query.OrderByDescending(p => p.ModifiedDate).ThenByDescending(p => p.ProductID),
            _ => query.OrderBy(p => p.Name)
        };

        var rows = query.Select(p => new ProductListItem
        {
            ProductID = p.ProductID,
            ProductNumber = p.ProductNumber,
            Name = p.Name,
            Subcategory = p.ProductSubcategory != null ? p.ProductSubcategory.Name : null,
            Category = p.ProductSubcategory != null ? p.ProductSubcategory.ProductCategory!.Name : null,
            Color = p.Color,
            ListPrice = p.ListPrice,
            SellEndDate = p.SellEndDate,
            DiscontinuedDate = p.DiscontinuedDate,
            ModifiedDate = p.ModifiedDate
        });

        var categories = await _context.ProductCategories.AsNoTracking().OrderBy(c => c.Name).ToListAsync();

        var model = new ProductIndexViewModel
        {
            Products = await PaginatedList<ProductListItem>.CreateAsync(rows, page, PageSize),
            Search = search,
            CategoryId = categoryId,
            Sort = sort,
            Categories = new SelectList(categories, nameof(ProductCategory.ProductCategoryID), nameof(ProductCategory.Name), categoryId),
            SortOptions = new SelectList(
                new[]
                {
                    new { Value = "name", Text = "Name A to Z" },
                    new { Value = "name_desc", Text = "Name Z to A" },
                    new { Value = "number", Text = "Product number" },
                    new { Value = "price", Text = "Price, low to high" },
                    new { Value = "price_desc", Text = "Price, high to low" },
                    new { Value = "modified_desc", Text = "Recently modified" }
                },
                "Value",
                "Text",
                sort ?? "name")
        };

        return View(model);
    }

    // GET: /Products/Details/5
    public async Task<IActionResult> Details(int? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var product = await LoadProductWithLookupsAsync(id.Value);
        if (product is null)
        {
            return NotFound();
        }

        // Calls the converted scalar function adventureworks2022_dbo.ufngetstock (was dbo.ufnGetStock) through EF Core raw SQL.
        // The interpolated value becomes a SQL parameter, not part of the SQL text.
        var stock = await _context.Database
            .SqlQuery<int>($"SELECT adventureworks2022_dbo.ufngetstock({product.ProductID}) AS \"Value\"")
            .SingleAsync();

        return View(new ProductDetailsViewModel { Product = product, StockLevel = stock });
    }

    // GET: /Products/Create
    public async Task<IActionResult> Create()
    {
        var product = new Product
        {
            MakeFlag = true,
            FinishedGoodsFlag = true,
            SafetyStockLevel = 100,
            ReorderPoint = 75,
            SellStartDate = DateTime.Today
        };

        await LoadLookupsAsync();
        return View(product);
    }

    // POST: /Products/Create
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create([Bind(EditableFields)] Product product)
    {
        product.NormalizeCodes();
        await CheckUniqueAsync(product);

        if (ModelState.IsValid)
        {
            try
            {
                _context.Products.Add(product);
                await _context.SaveChangesAsync();

                TempData[StatusMessage.Success] = $"Product \"{product.Name}\" was created with ID {product.ProductID}.";
                return RedirectToAction(nameof(Details), new { id = product.ProductID });
            }
            catch (DbUpdateException ex)
            {
                _logger.LogWarning(ex, "Insert into Production.Product failed");
                ModelState.AddModelError(string.Empty, SqlErrorMessages.Describe(ex));
            }
        }

        await LoadLookupsAsync();
        return View(product);
    }

    // GET: /Products/Edit/5
    public async Task<IActionResult> Edit(int? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var product = await _context.Products.AsNoTracking().FirstOrDefaultAsync(p => p.ProductID == id);
        if (product is null)
        {
            return NotFound();
        }

        product.NormalizeCodes();
        await LoadLookupsAsync();
        return View(product);
    }

    // POST: /Products/Edit/5
    // Loads the row, copies only the editable fields from the form onto it, then saves.
    // EF Core sends an UPDATE for the columns that actually changed.
    [HttpPost]
    [ActionName("Edit")]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> EditPost(int id)
    {
        var product = await _context.Products.FindAsync(id);
        if (product is null)
        {
            return NotFound();
        }

        var bound = await TryUpdateModelAsync(
            product,
            string.Empty,
            p => p.Name,
            p => p.ProductNumber,
            p => p.MakeFlag,
            p => p.FinishedGoodsFlag,
            p => p.Color,
            p => p.SafetyStockLevel,
            p => p.ReorderPoint,
            p => p.StandardCost,
            p => p.ListPrice,
            p => p.Size,
            p => p.SizeUnitMeasureCode,
            p => p.WeightUnitMeasureCode,
            p => p.Weight,
            p => p.DaysToManufacture,
            p => p.ProductLine,
            p => p.Class,
            p => p.Style,
            p => p.ProductSubcategoryID,
            p => p.ProductModelID,
            p => p.SellStartDate,
            p => p.SellEndDate,
            p => p.DiscontinuedDate);

        product.NormalizeCodes();
        await CheckUniqueAsync(product);

        if (bound && ModelState.IsValid)
        {
            try
            {
                await _context.SaveChangesAsync();

                TempData[StatusMessage.Success] = $"Product \"{product.Name}\" was saved.";
                return RedirectToAction(nameof(Details), new { id });
            }
            catch (DbUpdateException ex)
            {
                _logger.LogWarning(ex, "Update of Production.Product failed for ProductID {ProductId}", id);
                ModelState.AddModelError(string.Empty, SqlErrorMessages.Describe(ex));
            }
        }

        await LoadLookupsAsync();
        return View(product);
    }

    // GET: /Products/Delete/5
    public async Task<IActionResult> Delete(int? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var product = await LoadProductWithLookupsAsync(id.Value);
        return product is null ? NotFound() : View(product);
    }

    // POST: /Products/Delete/5
    // Most original AdventureWorks products are referenced by orders, inventory and price history,
    // so PostgreSQL refuses to delete them (foreign key violation, SQLSTATE 23503). Products you created yourself delete fine.
    [HttpPost]
    [ActionName("Delete")]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> DeleteConfirmed(int id)
    {
        var product = await _context.Products.FindAsync(id);
        if (product is null)
        {
            TempData[StatusMessage.Warning] = "That product no longer exists.";
            return RedirectToAction(nameof(Index));
        }

        try
        {
            _context.Products.Remove(product);
            await _context.SaveChangesAsync();

            TempData[StatusMessage.Success] = $"Product \"{product.Name}\" was deleted.";
            return RedirectToAction(nameof(Index));
        }
        catch (DbUpdateException ex)
        {
            _logger.LogWarning(ex, "Delete from Production.Product failed for ProductID {ProductId}", id);
            TempData[StatusMessage.Error] = SqlErrorMessages.Describe(ex);
            return RedirectToAction(nameof(Delete), new { id });
        }
    }

    /// <summary>Escapes the LIKE/ILIKE wildcards % and _ and the escape character \ itself.</summary>
    private static string EscapeLikePattern(string value) =>
        value.Replace("\\", "\\\\").Replace("%", "\\%").Replace("_", "\\_");

    private async Task<Product?> LoadProductWithLookupsAsync(int id)
    {
        var product = await _context.Products
            .AsNoTracking()
            .Include(p => p.ProductSubcategory)
                .ThenInclude(s => s!.ProductCategory)
            .Include(p => p.ProductModel)
            .FirstOrDefaultAsync(p => p.ProductID == id);

        product?.NormalizeCodes();
        return product;
    }

    /// <summary>Name and ProductNumber have unique indexes (AK_Product_Name, AK_Product_ProductNumber).</summary>
    private async Task CheckUniqueAsync(Product product)
    {
        if (!string.IsNullOrEmpty(product.Name) &&
            await _context.Products.AnyAsync(p => p.Name == product.Name && p.ProductID != product.ProductID))
        {
            ModelState.AddModelError(nameof(Product.Name), "Another product already uses this name (unique index AK_Product_Name).");
        }

        if (!string.IsNullOrEmpty(product.ProductNumber) &&
            await _context.Products.AnyAsync(p => p.ProductNumber == product.ProductNumber && p.ProductID != product.ProductID))
        {
            ModelState.AddModelError(nameof(Product.ProductNumber), "Another product already uses this number (unique index AK_Product_ProductNumber).");
        }
    }

    private async Task LoadLookupsAsync()
    {
        var subcategories = await _context.ProductSubcategories
            .AsNoTracking()
            .Include(s => s.ProductCategory)
            .OrderBy(s => s.ProductCategory!.Name)
            .ThenBy(s => s.Name)
            .ToListAsync();

        var groups = new Dictionary<int, SelectListGroup>();
        var subcategoryItems = new List<SelectListItem>();
        foreach (var subcategory in subcategories)
        {
            if (!groups.TryGetValue(subcategory.ProductCategoryID, out var group))
            {
                group = new SelectListGroup { Name = subcategory.ProductCategory?.Name ?? "Other" };
                groups.Add(subcategory.ProductCategoryID, group);
            }

            subcategoryItems.Add(new SelectListItem
            {
                Value = subcategory.ProductSubcategoryID.ToString(CultureInfo.InvariantCulture),
                Text = subcategory.Name,
                Group = group
            });
        }

        var models = await _context.ProductModels.AsNoTracking().OrderBy(m => m.Name).ToListAsync();
        var units = await _context.UnitMeasures.AsNoTracking().OrderBy(u => u.Name).ToListAsync();
        var colors = await _context.Products
            .Where(p => p.Color != null)
            .Select(p => p.Color!)
            .Distinct()
            .OrderBy(color => color)
            .ToListAsync();

        ViewData["Lookups"] = new ProductLookups
        {
            Subcategories = subcategoryItems,
            Models = models
                .Select(m => new SelectListItem(m.Name, m.ProductModelID.ToString(CultureInfo.InvariantCulture)))
                .ToList(),
            // UnitMeasureCode is char(3): "CM " comes back padded, so trim it to match Product.NormalizeCodes().
            UnitMeasures = units
                .Select(u => new SelectListItem($"{u.UnitMeasureCode.Trim()} ({u.Name})", u.UnitMeasureCode.Trim()))
                .ToList(),
            Colors = colors
        };
    }
}
