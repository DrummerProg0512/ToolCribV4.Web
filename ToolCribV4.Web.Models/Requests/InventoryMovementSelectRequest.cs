namespace ToolCribV4.Web.Models.Requests;

public sealed class InventoryMovementSelectRequest
{
    // When MovementID is supplied, the procedure ignores all other filters.
    public long? MovementID { get; set; }

    public long? ItemID { get; set; }

    public long? LocationID { get; set; }

    public long? InventoryMovementType { get; set; }

    public long? ProcurementLineID { get; set; }
}
