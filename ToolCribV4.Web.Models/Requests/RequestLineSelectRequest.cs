namespace ToolCribV4.Web.Models.Requests;

public sealed class RequestLineSelectRequest
{
    // When LineID is supplied, the procedure ignores the other filters.
    public long? LineID { get; set; }

    public long? RequestID { get; set; }

    public long? ItemID { get; set; }
}
