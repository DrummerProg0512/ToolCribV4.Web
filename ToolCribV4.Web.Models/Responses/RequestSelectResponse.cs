using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class RequestSelectResponse : BaseResponse
{
    public List<Request> Requests { get; set; } = new();
}
