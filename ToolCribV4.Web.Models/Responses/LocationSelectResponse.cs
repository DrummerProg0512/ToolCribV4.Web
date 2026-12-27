using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class LocationSelectResponse : BaseResponse
{
    public List<Location> Locations { get; set; } = new();
}
