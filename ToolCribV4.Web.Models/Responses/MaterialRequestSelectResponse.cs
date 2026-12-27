using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class MaterialRequestSelectResponse : BaseResponse
{
    public List<MaterialRequest> MaterialRequests { get; set; } = new();
}
