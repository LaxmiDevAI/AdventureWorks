namespace AdventureWorksCrud.Web.Models;

/// <summary>An employee in the Management chain dropdown.</summary>
public record EmployeeOption(int BusinessEntityID, string FullName, string JobTitle);

/// <summary>One row returned by the stored procedure dbo.uspGetEmployeeManagers.</summary>
public record ManagerChainRow(
    int RecursionLevel,
    int BusinessEntityID,
    string FirstName,
    string LastName,
    string OrganizationNode,
    string ManagerFirstName,
    string ManagerLastName);
