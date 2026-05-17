using PilotCustomers.Domain;

namespace PilotCustomers.Tests;

public class CnpjValidatorTests
{
    [Theory]
    [InlineData("12345678000199")]
    [InlineData("12.345.678/0001-99")]
    public void IsValid_accepts_14_digits(string document) =>
        Assert.True(CnpjValidator.IsValid(document));

    [Theory]
    [InlineData("")]
    [InlineData("123")]
    [InlineData("123456780001999")]
    public void IsValid_rejects_invalid(string document) =>
        Assert.False(CnpjValidator.IsValid(document));

    [Fact]
    public void Normalize_strips_non_digits()
    {
        Assert.Equal("12345678000199", CnpjValidator.Normalize("12.345.678/0001-99"));
    }
}
