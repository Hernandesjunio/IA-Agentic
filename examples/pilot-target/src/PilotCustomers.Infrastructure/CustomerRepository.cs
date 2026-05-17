using Dapper;
using Microsoft.Data.Sqlite;
using PilotCustomers.Domain;

namespace PilotCustomers.Infrastructure;

public sealed class CustomerRepository(string connectionString) : ICustomerRepository
{
    private sealed class CustomerRow
    {
        public string Id { get; init; } = "";
        public string Name { get; init; } = "";
        public string Document { get; init; } = "";
        public string Email { get; init; } = "";
        public long IsActive { get; init; }
        public string CreatedAt { get; init; } = "";
        public string UpdatedAt { get; init; } = "";
    }

    public async Task<Customer?> GetByIdAsync(Guid id, CancellationToken ct = default)
    {
        await using var connection = Open();
        var row = await connection.QuerySingleOrDefaultAsync<CustomerRow>(
            """
            SELECT Id, Name, Document, Email, IsActive, CreatedAt, UpdatedAt
            FROM Customers WHERE Id = @Id
            """,
            new { Id = id.ToString() });
        return row is null ? null : Map(row);
    }

    public async Task<IReadOnlyList<Customer>> ListActiveAsync(CancellationToken ct = default)
    {
        await using var connection = Open();
        var rows = await connection.QueryAsync<CustomerRow>(
            """
            SELECT Id, Name, Document, Email, IsActive, CreatedAt, UpdatedAt
            FROM Customers WHERE IsActive = 1 ORDER BY Name
            """);
        return rows.Select(Map).ToList();
    }

    public async Task<bool> ExistsActiveByDocumentAsync(
        string document,
        Guid? excludeId = null,
        CancellationToken ct = default)
    {
        await using var connection = Open();
        var count = await connection.ExecuteScalarAsync<int>(
            """
            SELECT COUNT(1) FROM Customers
            WHERE Document = @Document AND IsActive = 1
              AND (@ExcludeId IS NULL OR Id <> @ExcludeId)
            """,
            new { Document = document, ExcludeId = excludeId?.ToString() });
        return count > 0;
    }

    public async Task<Customer> InsertAsync(Customer customer, CancellationToken ct = default)
    {
        await using var connection = Open();
        await connection.ExecuteAsync(
            """
            INSERT INTO Customers (Id, Name, Document, Email, IsActive, CreatedAt, UpdatedAt)
            VALUES (@Id, @Name, @Document, @Email, @IsActive, @CreatedAt, @UpdatedAt)
            """,
            new
            {
                Id = customer.Id.ToString(),
                customer.Name,
                customer.Document,
                customer.Email,
                IsActive = customer.IsActive ? 1 : 0,
                CreatedAt = customer.CreatedAt.ToString("O"),
                UpdatedAt = customer.UpdatedAt.ToString("O")
            });
        return customer;
    }

    public async Task<bool> UpdateAsync(Customer customer, CancellationToken ct = default)
    {
        await using var connection = Open();
        var rows = await connection.ExecuteAsync(
            """
            UPDATE Customers
            SET Name = @Name, Document = @Document, Email = @Email,
                IsActive = @IsActive, UpdatedAt = @UpdatedAt
            WHERE Id = @Id
            """,
            new
            {
                Id = customer.Id.ToString(),
                customer.Name,
                customer.Document,
                customer.Email,
                IsActive = customer.IsActive ? 1 : 0,
                UpdatedAt = customer.UpdatedAt.ToString("O")
            });
        return rows > 0;
    }

    public async Task<bool> DeactivateAsync(Guid id, CancellationToken ct = default)
    {
        await using var connection = Open();
        var rows = await connection.ExecuteAsync(
            """
            UPDATE Customers SET IsActive = 0, UpdatedAt = @UpdatedAt WHERE Id = @Id AND IsActive = 1
            """,
            new { Id = id.ToString(), UpdatedAt = DateTimeOffset.UtcNow.ToString("O") });
        return rows > 0;
    }

    private SqliteConnection Open() => new(connectionString);

    private static Customer Map(CustomerRow row) => new()
    {
        Id = Guid.Parse(row.Id),
        Name = row.Name,
        Document = row.Document,
        Email = row.Email,
        IsActive = row.IsActive == 1,
        CreatedAt = DateTimeOffset.Parse(row.CreatedAt),
        UpdatedAt = DateTimeOffset.Parse(row.UpdatedAt)
    };
}
