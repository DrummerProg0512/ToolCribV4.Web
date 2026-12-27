using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class RequestInsertRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long RequesterUserID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long OrgUnitID { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string CurrentStatus { get; set; }

    public DateTime? SubmittedAt { get; set; }
}
