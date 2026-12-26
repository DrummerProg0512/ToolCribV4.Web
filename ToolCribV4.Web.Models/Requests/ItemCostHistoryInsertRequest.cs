using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class ItemCostHistoryInsertRequest
{
    public required long ItemID { get; set; }

    [Range(typeof(decimal), "0", "99999999999999999.99", ParseLimitsInInvariantCulture = true)]
    public required decimal UnitCost { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(3)]
    public required string Currency { get; set; }

    public required DateTime EffectiveFrom { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long Revision { get; set; }

    public required long ChangedByUserID { get; set; }
}
