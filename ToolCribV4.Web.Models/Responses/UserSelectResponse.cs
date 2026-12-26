using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class UserSelectResponse : BaseResponse
{
    public List<User> Users { get; set; } = new();
}
