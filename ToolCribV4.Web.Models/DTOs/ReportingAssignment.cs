namespace ToolCribV4.Web.Models.DTOs;

public sealed class ReportingAssignment
{
    public long AssignmentID { get; set; }

    public long SubjectUserID { get; set; }

    public long ApproverUserID { get; set; }

    public long? OrgUnitID { get; set; }

    public string Role { get; set; } = string.Empty;

    public DateTime EffectiveFrom { get; set; }

    public DateTime? EffectiveTo { get; set; }
}
