namespace ToolCribV4.Web.Models.DTOs;

public sealed class ItemCostHistory
{
    public long CostID { get; set; }

    public long ItemID { get; set; }

    public decimal UnitCost { get; set; }

    public string Currency { get; set; } = string.Empty;

    public DateTime EffectiveFrom { get; set; }

    public long Revision { get; set; }

    public long ChangedByUserID { get; set; }

    public DateTime RecordedAtUtc { get; set; }
}
