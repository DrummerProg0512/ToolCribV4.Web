using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class VendorItemSelectRequest
{
    // When VendorItemID is supplied, the procedure ignores all other filters.
    public long? VendorItemID { get; set; }

    public long? VendorID { get; set; }

    public long? ItemID { get; set; }

    [StringLength(100)]
    public string? VendorSku { get; set; }
}
