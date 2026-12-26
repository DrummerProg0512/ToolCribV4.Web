namespace ToolCribV4.Web.Models.DTOs;

public sealed class InventoryBalance
{
    public long BalanceID { get; set; }

    public long ItemID { get; set; }

    public long LocationID { get; set; }

    public decimal QuantityOnHand { get; set; }
}
