namespace ToolCribV4.Web.Models.DTOs;

public sealed class MaterialRequest
{
    public long MaterialRequestID { get; set; }

    public long VendorID { get; set; }

    public long CreatedByUserID { get; set; }

    public short CurrentStatusID { get; set; }

    public string? PurchaseRequestRef { get; set; }

    public DateTime CreatedAtUtc { get; set; }

    public long StatusVersion { get; set; }

    public string? PurchaseOrderRef { get; set; }
}
