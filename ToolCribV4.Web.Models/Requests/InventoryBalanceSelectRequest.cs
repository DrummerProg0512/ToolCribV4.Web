namespace ToolCribV4.Web.Models.Requests;

public sealed class InventoryBalanceSelectRequest
{
    // When BalanceID is supplied, the procedure ignores all other filters.
    public long? BalanceID { get; set; }

    public long? ItemID { get; set; }

    public long? LocationID { get; set; }
}
