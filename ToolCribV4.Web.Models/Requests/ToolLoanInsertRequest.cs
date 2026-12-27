using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class ToolLoanInsertRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long ToolID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long BorrowerUserID { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(200)]
    public required string IssueCondition { get; set; }

    public DateTime? ReturnedAt { get; set; }

    [StringLength(200)]
    public string? ReturnCondition { get; set; }
}
