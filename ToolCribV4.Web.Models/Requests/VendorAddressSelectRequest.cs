using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class VendorAddressSelectRequest
{
    // When AddressID is supplied, the other filters are ignored.
    public long? AddressID { get; set; }

    public long? VendorID { get; set; }

    [StringLength(30)]
    public string? AddressType { get; set; }

    public bool? IsPrimary { get; set; }

    public bool? IsActive { get; set; }
}
