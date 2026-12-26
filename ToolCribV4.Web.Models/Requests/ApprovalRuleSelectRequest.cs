using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class ApprovalRuleSelectRequest
{
    // When RuleID is supplied, the procedure ignores all other filters.
    public long? RuleID { get; set; }

    public long? PolicyID { get; set; }

    [StringLength(30)]
    public string? ApproverRole { get; set; }
}
