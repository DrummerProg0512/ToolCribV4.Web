using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class MaterialRequestInsertRequest
{
    public required long VendorID { get; set; }

    public required long CreatedByUserID { get; set; }

    public required short CurrentStatusID { get; set; }

    [StringLength(100)]
    public string? PurchaseRequestRef { get; set; }

    [StringLength(100)]
    public string? PurchaseOrderRef { get; set; }
}
