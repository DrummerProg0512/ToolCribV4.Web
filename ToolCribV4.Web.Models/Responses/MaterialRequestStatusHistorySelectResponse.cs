using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class MaterialRequestStatusHistorySelectResponse : BaseResponse
{
    public List<MaterialRequestStatusHistory> MaterialRequestStatusHistory { get; set; } = new();
}
