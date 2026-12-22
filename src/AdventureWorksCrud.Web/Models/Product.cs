using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AdventureWorksCrud.Web.Models;

/// <summary>
/// Production.Product (504 rows in AdventureWorks2022).
/// The rowguid column is deliberately not a property of this class: AdventureWorksContext maps it as a shadow
/// property (PostgreSQL uuid with a gen_random_uuid() default), so the database fills it on insert.
/// Validation attributes repeat the table's CHECK constraints so users get a friendly message before PostgreSQL rejects the row.
/// </summary>
[Table("Product", Schema = "Production")]
public class Product : IHasModifiedDate, IValidatableObject
{
    [Key]
    [Display(Name = "ID")]
    public int ProductID { get; set; }

    [Required]
    [StringLength(50)]
    public string Name { get; set; } = string.Empty;

    [Required]
    [StringLength(25)]
    [Display(Name = "Product number")]
    public string ProductNumber { get; set; } = string.Empty;

    [Display(Name = "Made in house")]
    public bool MakeFlag { get; set; }

    [Display(Name = "Finished good (can be sold)")]
    public bool FinishedGoodsFlag { get; set; }

    [StringLength(15)]
    public string? Color { get; set; }

    [Display(Name = "Safety stock level")]
    [Range(1, short.MaxValue, ErrorMessage = "{0} must be greater than 0 (CK_Product_SafetyStockLevel).")]
    public short SafetyStockLevel { get; set; }

    [Display(Name = "Reorder point")]
    [Range(1, short.MaxValue, ErrorMessage = "{0} must be greater than 0 (CK_Product_ReorderPoint).")]
    public short ReorderPoint { get; set; }

    [Column(TypeName = "numeric(19,4)")]
    [Display(Name = "Standard cost")]
    [Range(typeof(decimal), "0", "1000000", ErrorMessage = "{0} must be between {1} and {2} (CK_Product_StandardCost).")]
    public decimal StandardCost { get; set; }

    [Column(TypeName = "numeric(19,4)")]
    [Display(Name = "List price")]
    [Range(typeof(decimal), "0", "1000000", ErrorMessage = "{0} must be between {1} and {2} (CK_Product_ListPrice).")]
    public decimal ListPrice { get; set; }

    [StringLength(5)]
    public string? Size { get; set; }

    [Column(TypeName = "char(3)")]
    [StringLength(3)]
    [Display(Name = "Size unit")]
    public string? SizeUnitMeasureCode { get; set; }

    [Column(TypeName = "char(3)")]
    [StringLength(3)]
    [Display(Name = "Weight unit")]
    public string? WeightUnitMeasureCode { get; set; }

    [Column(TypeName = "decimal(8, 2)")]
    public decimal? Weight { get; set; }

    [Display(Name = "Days to manufacture")]
    [Range(0, int.MaxValue, ErrorMessage = "{0} cannot be negative (CK_Product_DaysToManufacture).")]
    public int DaysToManufacture { get; set; }

    [Column(TypeName = "char(2)")]
    [StringLength(2)]
    [Display(Name = "Product line")]
    public string? ProductLine { get; set; }

    [Column(TypeName = "char(2)")]
    [StringLength(2)]
    public string? Class { get; set; }

    [Column(TypeName = "char(2)")]
    [StringLength(2)]
    public string? Style { get; set; }

    [Display(Name = "Subcategory")]
    public int? ProductSubcategoryID { get; set; }

    [Display(Name = "Model")]
    public int? ProductModelID { get; set; }

    [Column(TypeName = "timestamp without time zone")]
    [DataType(DataType.Date)]
    [Display(Name = "Sell start date")]
    public DateTime SellStartDate { get; set; }

    [Column(TypeName = "timestamp without time zone")]
    [DataType(DataType.Date)]
    [Display(Name = "Sell end date")]
    public DateTime? SellEndDate { get; set; }

    [Column(TypeName = "timestamp without time zone")]
    [DataType(DataType.Date)]
    [Display(Name = "Discontinued date")]
    public DateTime? DiscontinuedDate { get; set; }

    [Column(TypeName = "timestamp without time zone")]
    [Display(Name = "Last modified")]
    public DateTime ModifiedDate { get; set; }

    [ForeignKey(nameof(ProductSubcategoryID))]
    public ProductSubcategory? ProductSubcategory { get; set; }

    [ForeignKey(nameof(ProductModelID))]
    public ProductModel? ProductModel { get; set; }

    /// <summary>
    /// PostgreSQL pads char(n) columns with spaces, so ProductLine can come back as "R " and "CM " for unit codes.
    /// Trimming makes them match the dropdown values. Empty choices become NULL, which the CHECK constraints allow.
    /// </summary>
    public void NormalizeCodes()
    {
        Name = Name?.Trim() ?? string.Empty;
        ProductNumber = ProductNumber?.Trim() ?? string.Empty;
        Color = string.IsNullOrWhiteSpace(Color) ? null : Color.Trim();
        Size = string.IsNullOrWhiteSpace(Size) ? null : Size.Trim();
        ProductLine = NormalizeCode(ProductLine);
        Class = NormalizeCode(Class);
        Style = NormalizeCode(Style);
        SizeUnitMeasureCode = NormalizeCode(SizeUnitMeasureCode);
        WeightUnitMeasureCode = NormalizeCode(WeightUnitMeasureCode);
    }

    private static string? NormalizeCode(string? value) =>
        string.IsNullOrWhiteSpace(value) ? null : value.Trim().ToUpperInvariant();

    public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        if (SellEndDate is not null && SellEndDate.Value < SellStartDate)
        {
            yield return new ValidationResult(
                "Sell end date cannot be earlier than the sell start date (CK_Product_SellEndDate).",
                new[] { nameof(SellEndDate) });
        }

        if (Weight is not null && (Weight.Value <= 0m || Weight.Value > 999999.99m))
        {
            yield return new ValidationResult(
                "Weight must be greater than 0 (CK_Product_Weight) and fit decimal(8, 2).",
                new[] { nameof(Weight) });
        }

        if (!ProductCodes.IsAllowed(ProductCodes.ProductLines, ProductLine))
        {
            yield return new ValidationResult("Product line must be R, M, T or S (CK_Product_ProductLine).", new[] { nameof(ProductLine) });
        }

        if (!ProductCodes.IsAllowed(ProductCodes.Classes, Class))
        {
            yield return new ValidationResult("Class must be H, M or L (CK_Product_Class).", new[] { nameof(Class) });
        }

        if (!ProductCodes.IsAllowed(ProductCodes.Styles, Style))
        {
            yield return new ValidationResult("Style must be W, M or U (CK_Product_Style).", new[] { nameof(Style) });
        }
    }
}
