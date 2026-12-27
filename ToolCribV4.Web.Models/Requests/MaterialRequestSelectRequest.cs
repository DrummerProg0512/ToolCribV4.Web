namespace ToolCribV4.Web.Models.Requests;

public sealed class MaterialRequestSelectRequest
{
    // When MaterialRequestID is supplied, the other filters are ignored.
    public long? MaterialRequestID { get; set; }

    public long? VendorID { get; set; }

    public short? CurrentStatusID { get; set; }
}
