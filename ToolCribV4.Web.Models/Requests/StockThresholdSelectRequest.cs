namespace ToolCribV4.Web.Models.Requests;

public sealed class StockThresholdSelectRequest
{
    // When ThresholdID is supplied, the procedure ignores the other filters.
    public long? ThresholdID { get; set; }

    public long? ItemID { get; set; }

    public long? LocationID { get; set; }
}
