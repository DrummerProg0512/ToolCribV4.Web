using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ApprovalPolicySelectResponse : BaseResponse
{
    public List<ApprovalPolicy> ApprovalPolicies { get; set; } = new();
}
