using System.Net;
using System.Net.Http.Json;
using PilotCustomers.Api;

namespace PilotCustomers.Tests;

public class CustomersApiTests : IClassFixture<PilotApiFactory>
{
    private readonly HttpClient _client;

    public CustomersApiTests(PilotApiFactory factory) => _client = factory.CreateClient();

    [Fact]
    public async Task Health_returns_ok()
    {
        var response = await _client.GetAsync("/health");
        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
    }

    [Fact]
    public async Task Create_list_get_update_deactivate_flow()
    {
        var create = new CreateCustomerRequest(
            "Acme Ltda",
            "12345678000199",
            "contato@acme.com");

        var created = await _client.PostAsJsonAsync("/api/customers", create);
        Assert.Equal(HttpStatusCode.Created, created.StatusCode);
        var body = await created.Content.ReadFromJsonAsync<CustomerResponse>();
        Assert.NotNull(body);
        Assert.Equal(create.Name, body.Name);

        var list = await _client.GetFromJsonAsync<List<CustomerResponse>>("/api/customers");
        Assert.Contains(list!, c => c.Id == body.Id);

        var get = await _client.GetAsync($"/api/customers/{body.Id}");
        Assert.Equal(HttpStatusCode.OK, get.StatusCode);

        var duplicate = await _client.PostAsJsonAsync("/api/customers", create);
        Assert.Equal(HttpStatusCode.Conflict, duplicate.StatusCode);

        var update = new UpdateCustomerRequest("Acme SA", "12345678000199", "novo@acme.com");
        var updated = await _client.PutAsJsonAsync($"/api/customers/{body.Id}", update);
        Assert.Equal(HttpStatusCode.OK, updated.StatusCode);

        var deleted = await _client.DeleteAsync($"/api/customers/{body.Id}");
        Assert.Equal(HttpStatusCode.NoContent, deleted.StatusCode);

        var afterDelete = await _client.GetAsync($"/api/customers/{body.Id}");
        Assert.Equal(HttpStatusCode.NotFound, afterDelete.StatusCode);
    }
}
