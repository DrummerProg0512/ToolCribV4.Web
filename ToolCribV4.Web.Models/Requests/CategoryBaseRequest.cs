using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class CategoryBaseRequest
{
    [Required(AllowEmptyStrings = true)]
    [StringLength(200)]
    public required string Name { get; set; }
}
