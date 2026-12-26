namespace ToolCribV4.Web.Models.DTOs;

public sealed class InventoryMovement
{
    public long MovementID { get; set; }

    public long ItemID { get; set; }

    public long LocationID { get; set; }

    public long? ToolID { get; set; }

    public long? LoanID { get; set; }

    public long? LineID { get; set; }

    public long ActorUserID { get; set; }

    public long InventoryMovementType { get; set; }

    public decimal SignedQuantity { get; set; }

    public DateTime OccurredAt { get; set; }

    public long? ProcurementLineID { get; set; }
}
