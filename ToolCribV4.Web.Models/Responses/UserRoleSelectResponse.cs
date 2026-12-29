using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class UserRoleSelectResponse : BaseResponse
{
    public List<UserRole> UserRoles { get; set; } = new();
}
