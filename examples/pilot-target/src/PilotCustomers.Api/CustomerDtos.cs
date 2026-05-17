namespace PilotCustomers.Api;

public sealed record CreateCustomerRequest(string Name, string Document, string Email);

public sealed record UpdateCustomerRequest(string Name, string Document, string Email);

public sealed record CustomerResponse(
    Guid Id,
    string Name,
    string Document,
    string Email,
    bool IsActive,
    DateTimeOffset CreatedAt,
    DateTimeOffset UpdatedAt);
