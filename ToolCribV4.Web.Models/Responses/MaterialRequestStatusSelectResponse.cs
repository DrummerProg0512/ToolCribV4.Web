using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class MaterialRequestStatusSelectResponse : BaseResponse
{
    public List<MaterialRequestStatus> MaterialRequestStatuses { get; set; } = new();
}
