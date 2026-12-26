namespace ToolCribV4.Web.Models.DTOs;

public sealed class ApprovalDelegation
{
    public long DelegationID { get; set; }

    public long DelegatorUserID { get; set; }

    public long DelegateUserID { get; set; }

    public DateTime EffectiveFrom { get; set; }

    public DateTime? EffectiveTo { get; set; }
}
