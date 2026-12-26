using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class CatalogItemAttachmentBaseRequest
{
    public required long ItemID { get; set; }

    public required long FileID { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string AttachmentKind { get; set; }
}
