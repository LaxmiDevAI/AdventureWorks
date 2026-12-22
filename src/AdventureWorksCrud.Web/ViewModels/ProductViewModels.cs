using AdventureWorksCrud.Web.Infrastructure;
using AdventureWorksCrud.Web.Models;
using Microsoft.AspNetCore.Mvc.Rendering;

namespace AdventureWorksCrud.Web.ViewModels;

/// <summary>One row of the product list (an EF Core projection, so only these columns are read).</summary>
public class ProductListItem
{
    public int ProductID { get; set; }

    public string ProductNumber { get; set; } = string.Empty;

    public string Name { get; set; } = string.Empty;

    public string? Category { get; set; }

    public string? Subcategory { get; set; }

    public string? Color { get; set; }

    public decimal ListPrice { get; set; }

    public DateTime? SellEndDate { get; set; }

    public DateTime? DiscontinuedDate { get; set; }

    public DateTime ModifiedDate { get; set; }

    public string Status =>
        DiscontinuedDate is not null ? "Discontinued"
        : SellEndDate is not null && SellEndDate.Value.Date < DateTime.Today ? "No longer sold"
        : "Selling";
}

public class ProductIndexViewModel
{
    public required PaginatedList<ProductListItem> Products { get; init; }

    public string? Search { get; init; }

    public int? CategoryId { get; init; }

    public string? Sort { get; init; }

    public IEnumerable<SelectListItem> Categories { get; init; } = Enumerable.Empty<SelectListItem>();

    public IEnumerable<SelectListItem> SortOptions { get; init; } = Enumerable.Empty<SelectListItem>();
}

public class ProductDetailsViewModel
{
    public required Product Product { get; init; }

    /// <summary>Result of the scalar function dbo.ufnGetStock(ProductID).</summary>
    public int StockLevel { get; init; }
}

/// <summary>Dropdown data for the product create and edit forms (passed in ViewData["Lookups"]).</summary>
public class ProductLookups
{
    public List<SelectListItem> Subcategories { get; init; } = new();

    public List<SelectListItem> Models { get; init; } = new();

    public List<SelectListItem> UnitMeasures { get; init; } = new();

    public List<string> Colors { get; init; } = new();

    public List<SelectListItem> ProductLines { get; init; } = ToItems(ProductCodes.ProductLines);

    public List<SelectListItem> Classes { get; init; } = ToItems(ProductCodes.Classes);

    public List<SelectListItem> Styles { get; init; } = ToItems(ProductCodes.Styles);

    private static List<SelectListItem> ToItems(IReadOnlyDictionary<string, string> codes) =>
        codes.Select(pair => new SelectListItem($"{pair.Value} ({pair.Key})", pair.Key)).ToList();
}
