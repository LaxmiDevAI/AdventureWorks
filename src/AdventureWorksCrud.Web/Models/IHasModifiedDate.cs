namespace AdventureWorksCrud.Web.Models;

/// <summary>
/// Every AdventureWorks table has a ModifiedDate column. AdventureWorksContext.SaveChanges
/// fills it in for entities that implement this interface.
/// </summary>
public interface IHasModifiedDate
{
    DateTime ModifiedDate { get; set; }
}
