using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ItemCostHistorySelectResponse : BaseResponse
{
    public List<ItemCostHistory> ItemCostHistories { get; set; } = new();
}
