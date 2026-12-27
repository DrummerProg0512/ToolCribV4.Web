namespace ToolCribV4.Web.Models.Requests;

public sealed class ToolConditionAttachmentSelectRequest
{
    // When ToolConditionAttachmentID is supplied, the procedure ignores the other filters.
    public long? ToolConditionAttachmentID { get; set; }

    public long? HistoryID { get; set; }

    public long? FileID { get; set; }
}
