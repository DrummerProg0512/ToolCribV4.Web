using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class MovementCostAllocationSelectResponse : BaseResponse
{
    public List<MovementCostAllocation> MovementCostAllocations { get; set; } = new();
}
