using System.ComponentModel.DataAnnotations;

namespace AdventureWorksCrud.Web.Models;

/// <summary>
/// HumanResources.Department. This class is NOT part of the EF Core model on purpose:
/// it is read and written with plain ADO.NET in Data/DepartmentRepository.cs.
/// </summary>
public class Department
{
    [Display(Name = "ID")]
    public short DepartmentID { get; set; }

    [Required]
    [StringLength(50)]
    public string Name { get; set; } = string.Empty;

    [Required]
    [StringLength(50)]
    [Display(Name = "Group name")]
    public string GroupName { get; set; } = string.Empty;

    [Display(Name = "Last modified")]
    public DateTime ModifiedDate { get; set; }

    /// <summary>Rows in HumanResources.EmployeeDepartmentHistory with no EndDate.</summary>
    [Display(Name = "Current employees")]
    public int CurrentEmployeeCount { get; set; }
}
