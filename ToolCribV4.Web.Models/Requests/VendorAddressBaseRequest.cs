using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class VendorAddressBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long VendorID { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string AddressType { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(200)]
    public required string AddressLine1 { get; set; }

    [StringLength(200)]
    public string? AddressLine2 { get; set; }

    [StringLength(100)]
    public string? Locality { get; set; }

    [StringLength(100)]
    public string? AdministrativeArea { get; set; }

    [StringLength(30)]
    public string? PostalCode { get; set; }

    [StringLength(2)]
    public string? CountryCode { get; set; }

    public required bool IsPrimary { get; set; }

    public required bool IsActive { get; set; }
}
