using Microsoft.Extensions.DependencyInjection;
using PilotCustomers.Domain;

namespace PilotCustomers.Infrastructure;

public static class ServiceCollectionExtensions
{
    public static IServiceCollection AddPilotCustomersInfrastructure(
        this IServiceCollection services,
        string connectionString)
    {
        services.AddSingleton<ICustomerRepository>(_ => new CustomerRepository(connectionString));
        return services;
    }
}
