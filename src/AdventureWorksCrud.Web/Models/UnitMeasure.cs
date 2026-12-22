using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AdventureWorksCrud.Web.Models;

/// <summary>Production.UnitMeasure (CM, LB, G, ...), used for the size and weight unit dropdowns.</summary>
[Table("UnitMeasure", Schema = "Production")]
public class UnitMeasure
{
    [Key]
    [Column(TypeName = "char(3)")]
    [StringLength(3)]
    public string UnitMeasureCode { get; set; } = string.Empty;

    [Required]
    [StringLength(50)]
    public string Name { get; set; } = string.Empty;
}
