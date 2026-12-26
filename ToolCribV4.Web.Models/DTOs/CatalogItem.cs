namespace ToolCribV4.Web.Models.DTOs;

public sealed class CatalogItem
{
    public long ItemID { get; set; }

    public long CategoryID { get; set; }

    public long TypeID { get; set; }

    public long BrandID { get; set; }

    public string Description { get; set; } = string.Empty;

    public string UnitOfMeasure { get; set; } = string.Empty;
}
