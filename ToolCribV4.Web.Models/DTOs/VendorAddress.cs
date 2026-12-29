namespace ToolCribV4.Web.Models.DTOs;

public sealed class VendorAddress
{
    public long AddressID { get; set; }

    public long VendorID { get; set; }

    public string AddressType { get; set; } = string.Empty;

    public string AddressLine1 { get; set; } = string.Empty;

    public string? AddressLine2 { get; set; }

    public string? Locality { get; set; }

    public string? AdministrativeArea { get; set; }

    public string? PostalCode { get; set; }

    public string? CountryCode { get; set; }

    public bool IsPrimary { get; set; }

    public bool IsActive { get; set; }
}
