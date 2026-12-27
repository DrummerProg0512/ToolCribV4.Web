namespace ToolCribV4.Web.Models.DTOs;

public sealed class MovementCostAllocation
{
    public long AllocationID { get; set; }

    public long MovementID { get; set; }

    public long LayerID { get; set; }

    public long? ReversesAllocationID { get; set; }

    public decimal SignedQuantity { get; set; }
}
