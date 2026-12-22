using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AdventureWorksCrud.Web.Models;

/// <summary>
/// Production.ProductModel, used only as a dropdown list here.
/// Its typed XML columns (CatalogDescription, Instructions) are not mapped.
/// </summary>
[Table("ProductModel", Schema = "Production")]
public class ProductModel
{
    [Key]
    public int ProductModelID { get; set; }

    [Required]
    [StringLength(50)]
    public string Name { get; set; } = string.Empty;
}
