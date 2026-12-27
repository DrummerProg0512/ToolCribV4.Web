using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class RequestAttachmentBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long RequestID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long FileID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public long? LineID { get; set; }
}
