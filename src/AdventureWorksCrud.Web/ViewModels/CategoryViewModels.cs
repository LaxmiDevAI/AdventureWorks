using Microsoft.AspNetCore.Mvc.Rendering;

namespace AdventureWorksCrud.Web.ViewModels;

public class CategoryListItem
{
    public int ProductCategoryID { get; set; }

    public string Name { get; set; } = string.Empty;

    public int SubcategoryCount { get; set; }

    public int ProductCount { get; set; }

    public DateTime ModifiedDate { get; set; }
}

public class SubcategoryListItem
{
    public int ProductSubcategoryID { get; set; }

    public string Name { get; set; } = string.Empty;

    public int ProductCategoryID { get; set; }

    public string CategoryName { get; set; } = string.Empty;

    public int ProductCount { get; set; }

    public DateTime ModifiedDate { get; set; }
}

public class SubcategoryIndexViewModel
{
    public IReadOnlyList<SubcategoryListItem> Subcategories { get; init; } = Array.Empty<SubcategoryListItem>();

    public int? CategoryId { get; init; }

    public IEnumerable<SelectListItem> Categories { get; init; } = Enumerable.Empty<SelectListItem>();
}
