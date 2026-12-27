namespace ToolCribV4.Web.Models.Requests;

public sealed class ToolLoanSelectRequest
{
    // When LoanID is supplied, the other filters are ignored.
    public long? LoanID { get; set; }

    public long? ToolID { get; set; }

    public long? BorrowerUserID { get; set; }
}
