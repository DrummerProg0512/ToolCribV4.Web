namespace ToolCribV4.Web.Models.DTOs;

public sealed class RequestStatusHistory
{
    public long HistoryID { get; set; }

    public long RequestID { get; set; }

    public string? PreviousStatus { get; set; }

    public string NewStatus { get; set; } = string.Empty;

    public long ChangedByUserID { get; set; }

    public DateTime ChangedAtUtc { get; set; }

    public string? Reason { get; set; }

    public long StatusVersion { get; set; }
}
