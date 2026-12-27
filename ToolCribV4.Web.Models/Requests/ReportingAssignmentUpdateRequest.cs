using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

// This is a full update; null OrgUnitID and EffectiveTo clear the stored values.
public sealed class ReportingAssignmentUpdateRequest : ReportingAssignmentBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long AssignmentID { get; set; }
}
