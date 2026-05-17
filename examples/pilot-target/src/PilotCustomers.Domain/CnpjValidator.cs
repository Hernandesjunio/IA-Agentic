namespace PilotCustomers.Domain;

public static class CnpjValidator
{
    public static bool IsValid(string? document)
    {
        if (string.IsNullOrWhiteSpace(document))
            return false;

        var digits = new string(document.Where(char.IsDigit).ToArray());
        return digits.Length == 14;
    }

    public static string Normalize(string document) =>
        new string(document.Where(char.IsDigit).ToArray());
}
