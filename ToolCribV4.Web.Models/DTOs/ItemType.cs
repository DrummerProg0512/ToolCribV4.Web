namespace ToolCribV4.Web.Models.DTOs;

public sealed class ItemType
{
    public long TypeID { get; set; }

    public string Name { get; set; } = string.Empty;

    public string TrackingKind { get; set; } = string.Empty;
}
