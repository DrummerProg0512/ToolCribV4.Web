using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class MaterialRequestLineSelectResponse : BaseResponse
{
    public List<MaterialRequestLine> MaterialRequestLines { get; set; } = new();
}
