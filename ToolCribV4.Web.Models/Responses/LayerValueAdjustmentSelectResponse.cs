using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class LayerValueAdjustmentSelectResponse : BaseResponse
{
    public List<LayerValueAdjustment> LayerValueAdjustments { get; set; } = new();
}
