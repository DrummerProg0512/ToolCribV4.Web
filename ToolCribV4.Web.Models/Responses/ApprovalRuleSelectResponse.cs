using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ApprovalRuleSelectResponse : BaseResponse
{
    public List<ApprovalRule> ApprovalRules { get; set; } = new();
}
