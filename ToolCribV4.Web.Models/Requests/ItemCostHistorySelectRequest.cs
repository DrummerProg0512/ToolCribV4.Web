namespace ToolCribV4.Web.Models.Requests;

public sealed class ItemCostHistorySelectRequest
{
    // When CostID is supplied, the procedure ignores all other filters.
    public long? CostID { get; set; }

    public long? ItemID { get; set; }

    public DateTime? EffectiveFrom { get; set; }
}
