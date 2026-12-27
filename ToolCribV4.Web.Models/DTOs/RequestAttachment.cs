namespace ToolCribV4.Web.Models.DTOs;

public sealed class RequestAttachment
{
    public long AttachmentID { get; set; }

    public long RequestID { get; set; }

    public long FileID { get; set; }

    public long? LineID { get; set; }
}
