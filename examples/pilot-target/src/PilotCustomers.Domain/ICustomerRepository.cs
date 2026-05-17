namespace PilotCustomers.Domain;

public interface ICustomerRepository
{
    Task<Customer?> GetByIdAsync(Guid id, CancellationToken ct = default);
    Task<IReadOnlyList<Customer>> ListActiveAsync(CancellationToken ct = default);
    Task<bool> ExistsActiveByDocumentAsync(string document, Guid? excludeId = null, CancellationToken ct = default);
    Task<Customer> InsertAsync(Customer customer, CancellationToken ct = default);
    Task<bool> UpdateAsync(Customer customer, CancellationToken ct = default);
    Task<bool> DeactivateAsync(Guid id, CancellationToken ct = default);
}
