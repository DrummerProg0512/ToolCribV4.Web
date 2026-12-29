using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class VendorSelectRequest
{
    // When VendorID is supplied, the procedure ignores the name filter.
    public long? VendorID { get; set; }

    [StringLength(200)]
    public string? Name { get; set; }
}
