namespace ToolCribV4.Web.Models.DTOs;

public sealed class ToolLoan
{
    public long LoanID { get; set; }

    public long ToolID { get; set; }

    public long BorrowerUserID { get; set; }

    public DateTime IssuedAt { get; set; }

    public string IssueCondition { get; set; } = string.Empty;

    public DateTime? ReturnedAt { get; set; }

    public string? ReturnCondition { get; set; }
}
