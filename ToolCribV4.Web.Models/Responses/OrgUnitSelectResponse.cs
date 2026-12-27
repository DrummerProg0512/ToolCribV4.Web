using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class OrgUnitSelectResponse : BaseResponse
{
    public List<OrgUnit> OrgUnits { get; set; } = new();
}
