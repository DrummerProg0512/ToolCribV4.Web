using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class BrandSelectResponse : BaseResponse
{
    public List<Brand> Brands { get; set; } = new();
}
