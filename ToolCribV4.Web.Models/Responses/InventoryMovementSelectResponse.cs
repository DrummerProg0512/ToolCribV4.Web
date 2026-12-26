using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class InventoryMovementSelectResponse : BaseResponse
{
    public List<InventoryMovement> InventoryMovements { get; set; } = new();
}
