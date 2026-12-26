namespace ToolCribV4.Web.Models.Requests;

public sealed class AcquisitionLayerSelectRequest
{
    // When LayerID is supplied, the procedure ignores all other filters.
    public long? LayerID { get; set; }

    public long? ItemID { get; set; }

    public long? OriginMovementID { get; set; }
}
