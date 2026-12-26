namespace ToolCribV4.Web.Models.Requests;

public sealed class ApprovalStepSelectRequest
{
    // When ApprovalID is supplied, the procedure ignores all other filters.
    public long? ApprovalID { get; set; }

    public long? RequestID { get; set; }

    public long? RuleID { get; set; }

    public long? AssignedUserID { get; set; }
}
