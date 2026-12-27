using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ReportingAssignmentSelectResponse : BaseResponse
{
    public List<ReportingAssignment> ReportingAssignments { get; set; } = new();
}
