namespace ToolCribV4.Web.Models.DTOs;

public sealed class CatalogItemAttachment
{
    public long CatalogItemAttachmentID { get; set; }

    public long ItemID { get; set; }

    public long FileID { get; set; }

    public string AttachmentKind { get; set; } = string.Empty;
}
