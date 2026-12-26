using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class InventoryBalanceUpdateRequest : InventoryBalanceBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long BalanceID { get; set; }
}
