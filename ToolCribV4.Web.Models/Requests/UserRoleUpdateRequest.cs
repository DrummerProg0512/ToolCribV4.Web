using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class UserRoleUpdateRequest : UserRoleBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long NewRoleID { get; set; }
}
