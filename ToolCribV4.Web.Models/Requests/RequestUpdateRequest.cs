using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

// Full assignment: a null SubmittedAt is supplied to SQL, rather than omitted.
public sealed class RequestUpdateRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long RequestID { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string CurrentStatus { get; set; }

    public required DateTime? SubmittedAt { get; set; }

    [Range(typeof(long), "0", "9223372036854775807")]
    public required long ExpectedVersion { get; set; }
}
