using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ApprovalDelegationSelectResponse : BaseResponse
{
    public List<ApprovalDelegation> ApprovalDelegations { get; set; } = new();
}
