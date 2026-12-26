using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class InventoryMovementTypeSelectResponse : BaseResponse
{
    public List<InventoryMovementType> InventoryMovementTypes { get; set; } = new();
}
