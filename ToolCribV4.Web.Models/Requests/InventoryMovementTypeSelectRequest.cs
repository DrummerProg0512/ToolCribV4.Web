using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class InventoryMovementTypeSelectRequest
{
    // When InventoryMovementTypeID is supplied, the procedure ignores all other filters.
    public long? InventoryMovementTypeID { get; set; }

    [StringLength(30)]
    public string? Code { get; set; }

    public bool? IsActive { get; set; }
}
