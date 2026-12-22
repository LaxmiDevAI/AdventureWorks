using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AdventureWorksCrud.Web.Models;

/// <summary>Production.ProductSubcategory (Mountain Bikes, Helmets, ...).</summary>
[Table("ProductSubcategory", Schema = "Production")]
public class ProductSubcategory : IHasModifiedDate
{
    [Key]
    [Display(Name = "ID")]
    public int ProductSubcategoryID { get; set; }

    [Display(Name = "Category")]
    [Range(1, int.MaxValue, ErrorMessage = "Choose a category.")]
    public int ProductCategoryID { get; set; }

    [Required]
    [StringLength(50)]
    public string Name { get; set; } = string.Empty;

    [Column(TypeName = "timestamp without time zone")]
    [Display(Name = "Last modified")]
    public DateTime ModifiedDate { get; set; }

    [ForeignKey(nameof(ProductCategoryID))]
    public ProductCategory? ProductCategory { get; set; }

    public ICollection<Product> Products { get; set; } = new List<Product>();
}
