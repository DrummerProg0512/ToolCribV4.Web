using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class SerializedToolInsertRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long ItemID { get; set; }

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

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long AcquisitionLayerID { get; set; }
}
