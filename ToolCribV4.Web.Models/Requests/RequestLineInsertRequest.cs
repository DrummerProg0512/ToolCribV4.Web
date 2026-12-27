using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class RequestLineInsertRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long RequestID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long ItemID { get; set; }

    [Range(typeof(decimal), "0", "999999999999999.9999", MinimumIsExclusive = true, ParseLimitsInInvariantCulture = true)]
    public required decimal Quantity { get; set; }

    [Range(typeof(decimal), "0", "99999999999999999.99", ParseLimitsInInvariantCulture = true)]
    public decimal? SubmittedUnitCost { get; set; }

    [StringLength(3)]
    public string? Currency { get; set; }

    [Range(typeof(decimal), "0", "99999999999999999.99", ParseLimitsInInvariantCulture = true)]
    public decimal? SubmittedLineTotal { get; set; }
}
