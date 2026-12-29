using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class UserRoleBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long UserID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long RoleID { get; set; }
}
