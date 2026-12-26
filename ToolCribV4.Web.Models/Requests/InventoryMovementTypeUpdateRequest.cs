using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class InventoryMovementTypeUpdateRequest : InventoryMovementTypeBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long InventoryMovementTypeID { get; set; }
}
