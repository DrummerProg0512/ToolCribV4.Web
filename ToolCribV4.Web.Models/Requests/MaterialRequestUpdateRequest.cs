using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

// This is a full update; null purchase references clear the stored values.
public sealed class MaterialRequestUpdateRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long MaterialRequestID { get; set; }

    public required long VendorID { get; set; }

    public required short CurrentStatusID { get; set; }

    [StringLength(100)]
    public string? PurchaseRequestRef { get; set; }

    [StringLength(100)]
    public string? PurchaseOrderRef { get; set; }

    [Range(typeof(long), "0", "9223372036854775807")]
    public required long ExpectedVersion { get; set; }
}
