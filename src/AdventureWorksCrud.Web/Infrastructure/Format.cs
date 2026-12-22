using System.Globalization;

namespace AdventureWorksCrud.Web.Infrastructure;

/// <summary>Display formats that do not depend on the laptop's regional settings.</summary>
public static class Format
{
    public static string Money(decimal value) => "$" + value.ToString("N2", CultureInfo.InvariantCulture);

    public static string Money(decimal? value) => value is null ? string.Empty : Money(value.Value);

    public static string Number(decimal? value, int decimals = 2) =>
        value is null ? string.Empty : value.Value.ToString("N" + decimals.ToString(CultureInfo.InvariantCulture), CultureInfo.InvariantCulture);

    public static string Date(DateTime value) => value.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);

    public static string Date(DateTime? value) => value is null ? string.Empty : Date(value.Value);

    public static string Timestamp(DateTime value) => value.ToString("yyyy-MM-dd HH:mm", CultureInfo.InvariantCulture);
}
