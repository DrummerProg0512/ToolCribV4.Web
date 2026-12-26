using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class ApplicationRoleBaseRequest
{
    [Required(AllowEmptyStrings = true)]
    [StringLength(100)]
    public required string RoleName { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(300)]
    public required string Description { get; set; }
}
