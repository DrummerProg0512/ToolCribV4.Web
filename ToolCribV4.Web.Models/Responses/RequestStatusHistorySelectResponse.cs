using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class RequestStatusHistorySelectResponse : BaseResponse
{
    public List<RequestStatusHistory> RequestStatusHistories { get; set; } = new();
}
