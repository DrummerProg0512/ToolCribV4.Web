using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class ReportingAssignmentSelectRequest
{
    // When AssignmentID is supplied, the other filters are ignored.
    public long? AssignmentID { get; set; }

    public long? SubjectUserID { get; set; }

    public long? ApproverUserID { get; set; }

    public long? OrgUnitID { get; set; }

    [StringLength(30)]
    public string? Role { get; set; }
}
