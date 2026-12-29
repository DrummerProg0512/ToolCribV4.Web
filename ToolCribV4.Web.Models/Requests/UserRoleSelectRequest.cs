namespace ToolCribV4.Web.Models.Requests;

public sealed class UserRoleSelectRequest
{
    public long? UserID { get; set; }

    public long? RoleID { get; set; }
}
