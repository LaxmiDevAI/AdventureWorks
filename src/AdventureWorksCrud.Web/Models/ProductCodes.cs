namespace AdventureWorksCrud.Web.Models;

/// <summary>
/// Allowed values for the single letter code columns of Production.Product.
/// They mirror the CHECK constraints CK_Product_ProductLine, CK_Product_Class and CK_Product_Style.
/// </summary>
public static class ProductCodes
{
    public static readonly IReadOnlyDictionary<string, string> ProductLines = new Dictionary<string, string>
    {
        ["R"] = "Road",
        ["M"] = "Mountain",
        ["T"] = "Touring",
        ["S"] = "Standard"
    };

    public static readonly IReadOnlyDictionary<string, string> Classes = new Dictionary<string, string>
    {
        ["H"] = "High",
        ["M"] = "Medium",
        ["L"] = "Low"
    };

    public static readonly IReadOnlyDictionary<string, string> Styles = new Dictionary<string, string>
    {
        ["W"] = "Women's",
        ["M"] = "Men's",
        ["U"] = "Universal"
    };

    /// <summary>Empty is allowed because the columns are nullable.</summary>
    public static bool IsAllowed(IReadOnlyDictionary<string, string> codes, string? value) =>
        string.IsNullOrWhiteSpace(value) || codes.ContainsKey(value.Trim().ToUpperInvariant());

    /// <summary>"R" becomes "Road (R)". Unknown values are shown as they are.</summary>
    public static string Describe(IReadOnlyDictionary<string, string> codes, string? value)
    {
        if (string.IsNullOrWhiteSpace(value))
        {
            return string.Empty;
        }

        var code = value.Trim().ToUpperInvariant();
        return codes.TryGetValue(code, out var text) ? $"{text} ({code})" : code;
    }
}
