namespace ToolCribV4.Web.Models.Requests;

public sealed class RequestAttachmentSelectRequest
{
    // When AttachmentID is supplied, the other filters are ignored.
    public long? AttachmentID { get; set; }

    public long? RequestID { get; set; }

    public long? FileID { get; set; }

    public long? LineID { get; set; }
}
