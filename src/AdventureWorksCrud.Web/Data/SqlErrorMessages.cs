using Npgsql;

namespace AdventureWorksCrud.Web.Data;

/// <summary>
/// Turns PostgreSQL SQLSTATE codes into messages a user can act on.
/// 23503 foreign key, 23505 unique, 23514 check, 23502 not null, 22001 value too long.
/// </summary>
public static class SqlErrorMessages
{
    public static string Describe(Exception exception)
    {
        var postgresException = FindPostgresException(exception);
        if (postgresException is null)
        {
            return exception.GetBaseException().Message;
        }

        var details = postgresException.Message;
        var messageText = postgresException.MessageText ?? string.Empty;
        return postgresException.SqlState switch
        {
            // PostgreSQL reports a blocked delete/update of a referenced row as
            // 'update or delete on table "x" violates foreign key constraint ... on table "y"'.
            "23503" when messageText.StartsWith("update or delete", StringComparison.OrdinalIgnoreCase)
                => "The database blocked this because other rows still point to this one. " + details,
            "23503"
                => "One of the selected values does not exist in the related table. " + details,
            "23514"
                => "A CHECK constraint rejected the values. " + details,
            "23505"
                => "That value has to be unique and another row already uses it. " + details,
            "23502"
                => "A required column was left empty. " + details,
            "22001"
                => "A value is longer than its column allows. " + details,
            _ => details
        };
    }

    private static PostgresException? FindPostgresException(Exception? exception)
    {
        while (exception is not null)
        {
            if (exception is PostgresException postgresException)
            {
                return postgresException;
            }

            exception = exception.InnerException;
        }

        return null;
    }
}
