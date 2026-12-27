namespace ToolCribV4.Web.Models.DTOs;

public sealed class Request
{
    public long RequestID { get; set; }

    public long RequesterUserID { get; set; }

    public long OrgUnitID { get; set; }

    public string CurrentStatus { get; set; } = string.Empty;

    public DateTime? SubmittedAt { get; set; }

    public long StatusVersion { get; set; }
}
