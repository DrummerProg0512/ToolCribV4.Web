using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class InventoryMovementTypeBaseRequest
{
    [Required(AllowEmptyStrings = true)]
    [StringLength(200)]
    public required string Description { get; set; }

    public required bool IsActive { get; set; }
}
