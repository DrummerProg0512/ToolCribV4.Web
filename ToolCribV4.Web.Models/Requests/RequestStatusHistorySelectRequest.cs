using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class RequestStatusHistorySelectRequest
{
    // When HistoryID is supplied, the procedure ignores the other filters.
    public long? HistoryID { get; set; }

    public long? RequestID { get; set; }

    [StringLength(30)]
    public string? NewStatus { get; set; }

    public long? ChangedByUserID { get; set; }
}
