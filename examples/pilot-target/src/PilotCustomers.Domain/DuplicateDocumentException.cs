namespace PilotCustomers.Domain;

public sealed class DuplicateDocumentException(string document)
    : Exception($"Active customer with document already exists: {MaskDocument(document)}")
{
    public string Document { get; } = document;

    private static string MaskDocument(string document)
    {
        var d = CnpjValidator.Normalize(document);
        return d.Length <= 4 ? "****" : $"****{d[^4..]}";
    }
}
