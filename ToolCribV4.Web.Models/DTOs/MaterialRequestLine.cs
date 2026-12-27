namespace ToolCribV4.Web.Models.DTOs;

public sealed class MaterialRequestLine
{
    public long MaterialRequestLineID { get; set; }

    public long MaterialRequestID { get; set; }

    public long ItemID { get; set; }

    public decimal RequestedQuantity { get; set; }

    public string Currency { get; set; } = string.Empty;

    public decimal? QuotedUnitCost { get; set; }

    public DateTime? QuotedCostAtUtc { get; set; }

    public string? LineNote { get; set; }
}
