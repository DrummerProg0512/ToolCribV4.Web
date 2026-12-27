using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class StockThresholdBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long ItemID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long LocationID { get; set; }

    [Range(typeof(decimal), "0", "999999999999999.9999", ParseLimitsInInvariantCulture = true)]
    public required decimal MinimumQuantity { get; set; }
}
