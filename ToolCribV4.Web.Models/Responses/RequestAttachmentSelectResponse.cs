using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class RequestAttachmentSelectResponse : BaseResponse
{
    public List<RequestAttachment> RequestAttachments { get; set; } = new();
}
