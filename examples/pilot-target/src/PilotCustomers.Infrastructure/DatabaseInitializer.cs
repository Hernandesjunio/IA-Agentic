using Microsoft.Data.Sqlite;

namespace PilotCustomers.Infrastructure;

public static class DatabaseInitializer
{
    private const string Schema = """
        CREATE TABLE IF NOT EXISTS Customers (
            Id TEXT NOT NULL PRIMARY KEY,
            Name TEXT NOT NULL,
            Document TEXT NOT NULL,
            Email TEXT NOT NULL,
            IsActive INTEGER NOT NULL DEFAULT 1,
            CreatedAt TEXT NOT NULL,
            UpdatedAt TEXT NOT NULL
        );
        CREATE UNIQUE INDEX IF NOT EXISTS IX_Customers_Document_Active
            ON Customers(Document) WHERE IsActive = 1;
        """;

    public static async Task InitializeAsync(string connectionString, CancellationToken ct = default)
    {
        await using var connection = new SqliteConnection(connectionString);
        await connection.OpenAsync(ct);
        await using var command = connection.CreateCommand();
        command.CommandText = Schema;
        await command.ExecuteNonQueryAsync(ct);
    }
}
