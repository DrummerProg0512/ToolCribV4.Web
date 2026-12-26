namespace ToolCribV4.Web.Models.DTOs;

public sealed class LayerBalance
{
    public long LayerBalanceID { get; set; }

    public long LayerID { get; set; }

    public long LocationID { get; set; }

    public decimal QuantityOnHand { get; set; }

    public long BalanceVersion { get; set; }
}
