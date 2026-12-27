using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class MaterialRequestLineBaseRequest
{
    public required long MaterialRequestID { get; set; }

    public required long ItemID { get; set; }

    [Range(typeof(decimal), "0", "999999999999999.9999", MinimumIsExclusive = true, ParseLimitsInInvariantCulture = true)]
    public required decimal RequestedQuantity { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(3)]
    public required string Currency { get; set; }

    [Range(typeof(decimal), "0", "999999999999999.9999", ParseLimitsInInvariantCulture = true)]
    public decimal? QuotedUnitCost { get; set; }

    public DateTime? QuotedCostAtUtc { get; set; }

    [StringLength(500)]
    public string? LineNote { get; set; }
}
