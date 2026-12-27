namespace ToolCribV4.Web.Models.Requests;

public sealed class MaterialRequestStatusHistorySelectRequest
{
    // When HistoryID is supplied, the other filters are ignored.
    public long? HistoryID { get; set; }

    public long? MaterialRequestID { get; set; }

    public short? NewStatusID { get; set; }
}
