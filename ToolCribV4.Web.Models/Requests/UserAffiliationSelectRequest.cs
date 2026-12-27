namespace ToolCribV4.Web.Models.Requests;

public sealed class UserAffiliationSelectRequest
{
    // When AffiliationID is supplied, the other filters are ignored.
    public long? AffiliationID { get; set; }

    public long? UserID { get; set; }

    public long? OrgUnitID { get; set; }
}
