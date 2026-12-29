using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

// This is a full update; null optional fields clear the stored values.
public sealed class VendorAddressUpdateRequest : VendorAddressBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long AddressID { get; set; }
}
