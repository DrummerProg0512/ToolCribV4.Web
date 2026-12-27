using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

// Both return fields are assigned directly; null clears the stored value.
public sealed class ToolLoanUpdateRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long LoanID { get; set; }

    public DateTime? ReturnedAt { get; set; }

    [StringLength(200)]
    public string? ReturnCondition { get; set; }
}
