using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

// This is a full update; null LineID clears the stored value.
public sealed class RequestAttachmentUpdateRequest : RequestAttachmentBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long AttachmentID { get; set; }
}
