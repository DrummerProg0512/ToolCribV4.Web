using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class ApprovalStepBaseRequest
{
    public required long RequestID { get; set; }

    public required long RuleID { get; set; }

    public required long AssignedUserID { get; set; }

    public long? ActedByUserID { get; set; }

    public long? DelegationID { get; set; }

    [StringLength(30)]
    public string? Decision { get; set; }

    public DateTime? DecidedAt { get; set; }
}
