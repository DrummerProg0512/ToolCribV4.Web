using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class RequestStatusSelectRequest
{
    // When StatusCode is supplied, the procedure ignores Label.
    [StringLength(30)]
    public string? StatusCode { get; set; }

    [StringLength(100)]
    public string? Label { get; set; }
}
