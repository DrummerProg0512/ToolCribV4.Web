namespace ToolCribV4.Web.Models.DTOs;

public sealed class ToolConditionAttachment
{
    public long ToolConditionAttachmentID { get; set; }

    public long HistoryID { get; set; }

    public long FileID { get; set; }

    public string AttachmentKind { get; set; } = string.Empty;
}
