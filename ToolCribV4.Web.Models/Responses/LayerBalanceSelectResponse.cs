using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class LayerBalanceSelectResponse : BaseResponse
{
    public List<LayerBalance> LayerBalances { get; set; } = new();
}
