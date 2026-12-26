namespace ToolCribV4.Web.Models.DTOs;

public sealed class ApplicationRole
{
    public long RoleID { get; set; }

    public string RoleName { get; set; } = string.Empty;

    public string Description { get; set; } = string.Empty;
}
