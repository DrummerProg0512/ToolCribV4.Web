using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ToolConditionAttachmentSelectResponse : BaseResponse
{
    public List<ToolConditionAttachment> ToolConditionAttachments { get; set; } = new();
}
