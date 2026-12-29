using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class VendorSelectResponse : BaseResponse
{
    public List<Vendor> Vendors { get; set; } = new();
}
