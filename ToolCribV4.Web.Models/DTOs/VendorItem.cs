namespace ToolCribV4.Web.Models.DTOs;

public sealed class VendorItem
{
    public long VendorItemID { get; set; }

    public long VendorID { get; set; }

    public long ItemID { get; set; }

    public string VendorSku { get; set; } = string.Empty;
}
