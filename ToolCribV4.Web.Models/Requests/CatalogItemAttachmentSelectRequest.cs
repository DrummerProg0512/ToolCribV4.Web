namespace ToolCribV4.Web.Models.Requests;

public sealed class CatalogItemAttachmentSelectRequest
{
    // When CatalogItemAttachmentID is supplied, the procedure ignores all other filters.
    public long? CatalogItemAttachmentID { get; set; }

    public long? ItemID { get; set; }

    public long? FileID { get; set; }
}
