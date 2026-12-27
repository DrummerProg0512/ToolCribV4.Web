using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class LowStockAlertSelectRequest
{
    // When AlertID is supplied, the procedure ignores all other filters.
    public long? AlertID { get; set; }

    public long? ThresholdID { get; set; }

    [StringLength(30)]
    public string? Status { get; set; }
}
