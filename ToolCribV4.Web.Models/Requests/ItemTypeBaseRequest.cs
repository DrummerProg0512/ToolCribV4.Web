using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class ItemTypeBaseRequest
{
    [Required(AllowEmptyStrings = true)]
    [StringLength(200)]
    public required string Name { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string TrackingKind { get; set; }
}
