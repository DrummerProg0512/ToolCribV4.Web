using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class LowStockAlertBaseRequest
{
    public required long ThresholdID { get; set; }

    public required decimal ObservedQuantity { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string Status { get; set; }
}
