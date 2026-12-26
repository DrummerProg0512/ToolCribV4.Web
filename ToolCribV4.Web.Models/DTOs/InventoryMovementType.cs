namespace ToolCribV4.Web.Models.DTOs;

public sealed class InventoryMovementType
{
    public long InventoryMovementTypeID { get; set; }

    public string Code { get; set; } = string.Empty;

    public string Description { get; set; } = string.Empty;

    public bool IsActive { get; set; }
}
