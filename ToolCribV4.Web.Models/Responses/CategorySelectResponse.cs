using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class CategorySelectResponse : BaseResponse
{
    public List<Category> Categories { get; set; } = new();
}
