using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class InventoryMovementTypeInsertRequest : InventoryMovementTypeBaseRequest
{
    [Required]
    [StringLength(30)]
    public required string Code { get; set; }
}
