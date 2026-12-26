using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class InventoryBalanceSelectResponse : BaseResponse
{
    public List<InventoryBalance> InventoryBalances { get; set; } = new();
}
