using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class SerializedToolUpdateRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long ToolID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long LocationID { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(100)]
    public required string SerialNumber { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string Status { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(200)]
    public required string CurrentCondition { get; set; }

    [Range(typeof(long), "0", "9223372036854775807")]
    public required long ExpectedVersion { get; set; }
}
