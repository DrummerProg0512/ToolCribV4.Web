using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class ApprovalDelegationUpdateRequest : ApprovalDelegationBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public long DelegationID { get; set; }
}
