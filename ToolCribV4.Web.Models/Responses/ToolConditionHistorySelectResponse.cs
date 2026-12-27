using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ToolConditionHistorySelectResponse : BaseResponse
{
    public List<ToolConditionHistory> ToolConditionHistories { get; set; } = new();
}
