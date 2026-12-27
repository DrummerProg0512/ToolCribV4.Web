namespace ToolCribV4.Web.Models.DTOs;

public sealed class LowStockAlert
{
    public long AlertID { get; set; }

    public long ThresholdID { get; set; }

    public decimal ObservedQuantity { get; set; }

    public DateTime OccurredAt { get; set; }

    public string Status { get; set; } = string.Empty;
}
