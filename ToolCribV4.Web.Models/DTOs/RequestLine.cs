namespace ToolCribV4.Web.Models.DTOs;

public sealed class RequestLine
{
    public long LineID { get; set; }

    public long RequestID { get; set; }

    public long ItemID { get; set; }

    public decimal Quantity { get; set; }

    public decimal? SubmittedUnitCost { get; set; }

    public string? Currency { get; set; }

    public decimal? SubmittedLineTotal { get; set; }

    public decimal DeliveredQuantity { get; set; }
}
