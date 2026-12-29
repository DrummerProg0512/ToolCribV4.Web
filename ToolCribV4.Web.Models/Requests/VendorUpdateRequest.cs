using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class VendorUpdateRequest : VendorBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public long VendorID { get; set; }
}
