namespace ToolCribV4.Web.Models.DTOs;

public sealed class ApprovalStep
{
    public long ApprovalID { get; set; }

    public long RequestID { get; set; }

    public long RuleID { get; set; }

    public long AssignedUserID { get; set; }

    public long? ActedByUserID { get; set; }

    public long? DelegationID { get; set; }

    public string? Decision { get; set; }

    public DateTime? DecidedAt { get; set; }
}
