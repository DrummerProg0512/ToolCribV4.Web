using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class InventoryBalanceBaseRequest
{
    public required long ItemID { get; set; }

    public required long LocationID { get; set; }

    [Range(typeof(decimal), "0", "999999999999999.9999", ParseLimitsInInvariantCulture = true)]
    public required decimal QuantityOnHand { get; set; }
}
