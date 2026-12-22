using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AdventureWorksCrud.Web.Models;

/// <summary>Production.ProductCategory (Bikes, Components, Clothing, Accessories).</summary>
[Table("ProductCategory", Schema = "Production")]
public class ProductCategory : IHasModifiedDate
{
    [Key]
    [Display(Name = "ID")]
    public int ProductCategoryID { get; set; }

    [Required]
    [StringLength(50)]
    public string Name { get; set; } = string.Empty;

    [Column(TypeName = "timestamp without time zone")]
    [Display(Name = "Last modified")]
    public DateTime ModifiedDate { get; set; }

    public ICollection<ProductSubcategory> Subcategories { get; set; } = new List<ProductSubcategory>();
}
