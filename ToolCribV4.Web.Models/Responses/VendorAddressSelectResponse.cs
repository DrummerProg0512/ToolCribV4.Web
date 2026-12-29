using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class VendorAddressSelectResponse : BaseResponse
{
    public List<VendorAddress> VendorAddresses { get; set; } = new();
}
