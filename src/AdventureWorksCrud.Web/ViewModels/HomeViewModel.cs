namespace AdventureWorksCrud.Web.ViewModels;

public class HomeViewModel
{
    public bool Connected { get; set; }

    public string? ConnectionError { get; set; }

    public string? DataSource { get; set; }

    public string? DatabaseName { get; set; }

    public string? ServerVersion { get; set; }

    public string ProviderName { get; set; } = string.Empty;

    public string Runtime { get; set; } = string.Empty;

    public int ProductCount { get; set; }

    public int CategoryCount { get; set; }

    public int SubcategoryCount { get; set; }

    public int DepartmentCount { get; set; }
}
