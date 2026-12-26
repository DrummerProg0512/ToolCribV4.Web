using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class ApplicationRoleSelectRequest
{
    // When RoleID is supplied, the procedure ignores the role name filter.
    public long? RoleID { get; set; }

    [StringLength(100)]
    public string? RoleName { get; set; }
}
