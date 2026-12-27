using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class StockThresholdSelectResponse : BaseResponse
{
    public List<StockThreshold> StockThresholds { get; set; } = new();
}
