using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc;
using PilotCustomers.Api;
using PilotCustomers.Domain;
using PilotCustomers.Infrastructure;
using Serilog;

var builder = WebApplication.CreateBuilder(args);

builder.Host.UseSerilog((ctx, cfg) =>
    cfg.ReadFrom.Configuration(ctx.Configuration).Enrich.FromLogContext().WriteTo.Console());

var connectionString = builder.Configuration.GetConnectionString("Default")
    ?? "Data Source=pilot-customers.db";

builder.Services.AddPilotCustomersInfrastructure(connectionString);
builder.Services.AddHealthChecks();

var app = builder.Build();

await DatabaseInitializer.InitializeAsync(connectionString);

app.UseSerilogRequestLogging();
app.MapHealthChecks("/health");

var customers = app.MapGroup("/api/customers").WithTags("Customers");

customers.MapGet("/", async (ICustomerRepository repo, CancellationToken ct) =>
{
    var list = await repo.ListActiveAsync(ct);
    return Results.Ok(list.Select(ToResponse));
});

customers.MapGet("/{id:guid}", async (Guid id, ICustomerRepository repo, CancellationToken ct) =>
{
    var customer = await repo.GetByIdAsync(id, ct);
    return customer is null || !customer.IsActive
        ? Results.NotFound()
        : Results.Ok(ToResponse(customer));
});

customers.MapPost("/", async (
    [FromBody] CreateCustomerRequest request,
    ICustomerRepository repo,
    CancellationToken ct) =>
{
    var validation = ValidateCreate(request);
    if (validation is not null)
        return validation;

    var document = CnpjValidator.Normalize(request.Document);
    if (await repo.ExistsActiveByDocumentAsync(document, ct: ct))
        return ProblemDuplicate(document);

    var now = DateTimeOffset.UtcNow;
    var customer = new Customer
    {
        Id = Guid.NewGuid(),
        Name = request.Name.Trim(),
        Document = document,
        Email = request.Email.Trim(),
        IsActive = true,
        CreatedAt = now,
        UpdatedAt = now
    };

    await repo.InsertAsync(customer, ct);
    return Results.Created($"/api/customers/{customer.Id}", ToResponse(customer));
});

customers.MapPut("/{id:guid}", async (
    Guid id,
    [FromBody] UpdateCustomerRequest request,
    ICustomerRepository repo,
    CancellationToken ct) =>
{
    var validation = ValidateUpdate(request);
    if (validation is not null)
        return validation;

    var existing = await repo.GetByIdAsync(id, ct);
    if (existing is null || !existing.IsActive)
        return Results.NotFound();

    var document = CnpjValidator.Normalize(request.Document);
    if (await repo.ExistsActiveByDocumentAsync(document, id, ct))
        return ProblemDuplicate(document);

    existing.Name = request.Name.Trim();
    existing.Document = document;
    existing.Email = request.Email.Trim();
    existing.UpdatedAt = DateTimeOffset.UtcNow;

    await repo.UpdateAsync(existing, ct);
    return Results.Ok(ToResponse(existing));
});

customers.MapDelete("/{id:guid}", async (Guid id, ICustomerRepository repo, CancellationToken ct) =>
{
    var deactivated = await repo.DeactivateAsync(id, ct);
    return deactivated ? Results.NoContent() : Results.NotFound();
});

app.Run();

static CustomerResponse ToResponse(Customer c) =>
    new(c.Id, c.Name, c.Document, c.Email, c.IsActive, c.CreatedAt, c.UpdatedAt);

static IResult? ValidateCreate(CreateCustomerRequest request)
{
    if (string.IsNullOrWhiteSpace(request.Name))
        return ProblemValidation("Name is required.", nameof(request.Name));
    if (!CnpjValidator.IsValid(request.Document))
        return ProblemValidation("Document must be a 14-digit CNPJ.", nameof(request.Document));
    if (string.IsNullOrWhiteSpace(request.Email) || !new EmailAddressAttribute().IsValid(request.Email))
        return ProblemValidation("A valid email is required.", nameof(request.Email));
    return null;
}

static IResult? ValidateUpdate(UpdateCustomerRequest request) =>
    ValidateCreate(new CreateCustomerRequest(request.Name, request.Document, request.Email));

static IResult ProblemValidation(string detail, string field) =>
    Results.ValidationProblem(new Dictionary<string, string[]>
    {
        [field] = [detail]
    });

static IResult ProblemDuplicate(string document) =>
    Results.Problem(
        detail: $"Active customer with document already exists.",
        statusCode: StatusCodes.Status409Conflict,
        title: "Duplicate document");

public partial class Program;
