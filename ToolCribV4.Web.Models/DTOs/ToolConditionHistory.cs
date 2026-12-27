namespace ToolCribV4.Web.Models.DTOs;

public sealed class ToolConditionHistory
{
    public long HistoryID { get; set; }

    public long ToolID { get; set; }

    public string? PreviousCondition { get; set; }

    public string NewCondition { get; set; } = string.Empty;

    public long ChangedByUserID { get; set; }

    public DateTime ChangedAtUtc { get; set; }

    public long? LoanID { get; set; }

    public string? Reason { get; set; }

    public long ConditionVersion { get; set; }
}
