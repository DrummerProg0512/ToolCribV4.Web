using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class ToolConditionAttachmentBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long HistoryID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long FileID { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string AttachmentKind { get; set; }
}
