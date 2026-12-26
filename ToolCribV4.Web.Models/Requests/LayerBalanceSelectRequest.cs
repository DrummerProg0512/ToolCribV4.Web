namespace ToolCribV4.Web.Models.Requests;

public sealed class LayerBalanceSelectRequest
{
    // When LayerBalanceID is supplied, the procedure ignores all other filters.
    public long? LayerBalanceID { get; set; }

    public long? LayerID { get; set; }

    public long? LocationID { get; set; }
}
