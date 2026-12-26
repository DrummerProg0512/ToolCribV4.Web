using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ApprovalStepSelectResponse : BaseResponse
{
    public List<ApprovalStep> ApprovalSteps { get; set; } = new();
}
