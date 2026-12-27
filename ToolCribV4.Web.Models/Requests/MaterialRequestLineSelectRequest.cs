namespace ToolCribV4.Web.Models.Requests;

public sealed class MaterialRequestLineSelectRequest
{
    // When MaterialRequestLineID is supplied, the other filters are ignored.
    public long? MaterialRequestLineID { get; set; }

    public long? MaterialRequestID { get; set; }

    public long? ItemID { get; set; }
}
