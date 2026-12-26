using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class AcquisitionLayerInsertRequest
{
    public required long ItemID { get; set; }

    public required long OriginMovementID { get; set; }

    [Range(typeof(decimal), "0", "999999999999999.9999", ParseLimitsInInvariantCulture = true)]
    public required decimal UnitCost { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(3)]
    public required string Currency { get; set; }

    [Range(typeof(decimal), "0", "999999999999999.9999", MinimumIsExclusive = true, ParseLimitsInInvariantCulture = true)]
    public required decimal AcquiredQuantity { get; set; }
}
