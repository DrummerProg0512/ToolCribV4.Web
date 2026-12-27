namespace ToolCribV4.Web.Models.Requests;

public sealed class ToolConditionHistorySelectRequest
{
    // When HistoryID is supplied, the procedure ignores the other filters.
    public long? HistoryID { get; set; }

    public long? ToolID { get; set; }

    public long? LoanID { get; set; }

    public long? ChangedByUserID { get; set; }
}
