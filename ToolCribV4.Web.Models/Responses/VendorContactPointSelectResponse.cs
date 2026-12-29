using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class VendorContactPointSelectResponse : BaseResponse
{
    public List<VendorContactPoint> VendorContactPoints { get; set; } = new();
}
