namespace ToolCribV4.Web.Models.DTOs;

public sealed class UserAffiliation
{
    public long AffiliationID { get; set; }

    public long UserID { get; set; }

    public long OrgUnitID { get; set; }

    public DateTime EffectiveFrom { get; set; }

    public DateTime? EffectiveTo { get; set; }
}
