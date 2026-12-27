using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class LowStockAlertSelectResponse : BaseResponse
{
    public List<LowStockAlert> LowStockAlerts { get; set; } = new();
}
