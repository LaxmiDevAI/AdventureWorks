using System.ComponentModel.DataAnnotations.Schema;

namespace AdventureWorksCrud.Web.Models;

/// <summary>
/// Read only rows from the view Sales.vSalesPerson.
/// Mapped as a keyless entity in AdventureWorksContext.OnModelCreating (HasNoKey + ToView).
/// Only the columns the report shows are mapped.
/// </summary>
public class SalesPersonSummary
{
    public int BusinessEntityID { get; set; }

    public string FirstName { get; set; } = string.Empty;

    public string LastName { get; set; } = string.Empty;

    public string JobTitle { get; set; } = string.Empty;

    public string? EmailAddress { get; set; }

    public string CountryRegionName { get; set; } = string.Empty;

    public string? TerritoryName { get; set; }

    public string? TerritoryGroup { get; set; }

    [Column(TypeName = "numeric(19,4)")]
    public decimal? SalesQuota { get; set; }

    [Column(TypeName = "numeric(19,4)")]
    public decimal SalesYTD { get; set; }

    [Column(TypeName = "numeric(19,4)")]
    public decimal SalesLastYear { get; set; }

    [NotMapped]
    public string FullName => $"{FirstName} {LastName}";

    /// <summary>Sales this year as a share of the quota, or null when there is no quota.</summary>
    [NotMapped]
    public decimal? QuotaPercent => SalesQuota is > 0m ? SalesYTD / SalesQuota.Value * 100m : null;
}
