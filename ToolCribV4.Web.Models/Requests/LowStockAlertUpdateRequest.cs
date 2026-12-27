using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class LowStockAlertUpdateRequest : LowStockAlertBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long AlertID { get; set; }
}
