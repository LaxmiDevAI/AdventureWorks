using Microsoft.EntityFrameworkCore;

namespace AdventureWorksCrud.Web.Infrastructure;

/// <summary>One page of an EF Core query (Skip/Take becomes LIMIT ... OFFSET on PostgreSQL).</summary>
public class PaginatedList<T> : List<T>
{
    private PaginatedList(List<T> items, int totalCount, int pageIndex, int pageSize)
    {
        TotalCount = totalCount;
        PageIndex = pageIndex;
        TotalPages = Math.Max(1, (int)Math.Ceiling(totalCount / (double)pageSize));
        AddRange(items);
    }

    public int PageIndex { get; }

    public int TotalPages { get; }

    public int TotalCount { get; }

    public bool HasPreviousPage => PageIndex > 1;

    public bool HasNextPage => PageIndex < TotalPages;

    public static async Task<PaginatedList<T>> CreateAsync(IQueryable<T> source, int pageIndex, int pageSize, CancellationToken cancellationToken = default)
    {
        var totalCount = await source.CountAsync(cancellationToken);
        var lastPage = Math.Max(1, (int)Math.Ceiling(totalCount / (double)pageSize));
        pageIndex = Math.Clamp(pageIndex, 1, lastPage);

        var items = await source
            .Skip((pageIndex - 1) * pageSize)
            .Take(pageSize)
            .ToListAsync(cancellationToken);

        return new PaginatedList<T>(items, totalCount, pageIndex, pageSize);
    }
}
