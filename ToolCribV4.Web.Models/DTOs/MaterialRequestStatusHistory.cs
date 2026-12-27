namespace ToolCribV4.Web.Models.DTOs;

public sealed class MaterialRequestStatusHistory
{
    public long HistoryID { get; set; }

    public long MaterialRequestID { get; set; }

    public short? PreviousStatusID { get; set; }

    public short NewStatusID { get; set; }

    public long ChangedByUserID { get; set; }

    public DateTime ChangedAtUtc { get; set; }

    public long StatusVersion { get; set; }

    public string? Reason { get; set; }
}
