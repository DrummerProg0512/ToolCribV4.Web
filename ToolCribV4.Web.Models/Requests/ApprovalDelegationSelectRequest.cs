namespace ToolCribV4.Web.Models.Requests;

public sealed class ApprovalDelegationSelectRequest
{
    // When DelegationID is supplied, the procedure ignores all other filters.
    public long? DelegationID { get; set; }

    public long? DelegatorUserID { get; set; }

    public long? DelegateUserID { get; set; }
}
