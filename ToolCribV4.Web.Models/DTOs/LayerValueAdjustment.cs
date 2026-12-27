namespace ToolCribV4.Web.Models.DTOs;

public sealed class LayerValueAdjustment
{
    public long AdjustmentID { get; set; }

    public long LayerID { get; set; }

    public long ActorUserID { get; set; }

    public decimal AmountDelta { get; set; }

    public DateTime RecordedAtUtc { get; set; }

    public string Reason { get; set; } = string.Empty;
}
