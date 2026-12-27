using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class RequestStatusUpdateRequest
{
    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string StatusCode { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(100)]
    public required string Label { get; set; }
}
