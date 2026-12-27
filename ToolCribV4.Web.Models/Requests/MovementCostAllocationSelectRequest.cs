namespace ToolCribV4.Web.Models.Requests;

public sealed class MovementCostAllocationSelectRequest
{
    // When AllocationID is supplied, the other filters are ignored.
    public long? AllocationID { get; set; }

    public long? MovementID { get; set; }

    public long? LayerID { get; set; }

    public long? ReversesAllocationID { get; set; }
}
