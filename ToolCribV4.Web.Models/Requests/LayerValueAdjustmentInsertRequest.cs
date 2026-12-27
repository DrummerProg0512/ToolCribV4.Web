using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class LayerValueAdjustmentInsertRequest
{
    public required long LayerID { get; set; }

    public required long ActorUserID { get; set; }

    public required decimal AmountDelta { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(500)]
    public required string Reason { get; set; }
}
