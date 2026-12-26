namespace ToolCribV4.Web.Models.Requests;

public sealed class CatalogItemSelectRequest
{
    // When ItemID is supplied, the procedure ignores all other filters.
    public long? ItemID { get; set; }

    public long? CategoryID { get; set; }

    public long? TypeID { get; set; }

    public long? BrandID { get; set; }
}
