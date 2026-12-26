namespace ToolCribV4.Web.Models.DTOs;

public sealed class AcquisitionLayer
{
    public long LayerID { get; set; }

    public long ItemID { get; set; }

    public long OriginMovementID { get; set; }

    public decimal UnitCost { get; set; }

    public string Currency { get; set; } = string.Empty;

    public decimal AcquiredQuantity { get; set; }

    public DateTime AcquiredAtUtc { get; set; }
}
