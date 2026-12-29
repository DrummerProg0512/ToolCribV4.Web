using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class VendorItemSelectResponse : BaseResponse
{
    public List<VendorItem> VendorItems { get; set; } = new();
}
