using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class ApprovalStepUpdateRequest : ApprovalStepBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public long ApprovalID { get; set; }
}
