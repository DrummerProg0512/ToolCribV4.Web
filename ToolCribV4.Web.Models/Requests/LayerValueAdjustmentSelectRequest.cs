namespace ToolCribV4.Web.Models.Requests;

public sealed class LayerValueAdjustmentSelectRequest
{
    // When AdjustmentID is supplied, the procedure ignores all other filters.
    public long? AdjustmentID { get; set; }

    public long? LayerID { get; set; }

    public long? ActorUserID { get; set; }
}
