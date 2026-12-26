using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ApplicationRoleSelectResponse : BaseResponse
{
    public List<ApplicationRole> ApplicationRoles { get; set; } = new();
}
