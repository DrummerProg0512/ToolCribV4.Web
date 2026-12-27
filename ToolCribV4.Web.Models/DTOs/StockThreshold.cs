namespace ToolCribV4.Web.Models.DTOs;

public sealed class StockThreshold
{
    public long ThresholdID { get; set; }

    public long ItemID { get; set; }

    public long LocationID { get; set; }

    public decimal MinimumQuantity { get; set; }
}
