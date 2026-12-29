using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class VendorContactPointBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long VendorID { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(20)]
    public required string ContactType { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(320)]
    public required string ContactValue { get; set; }

    [StringLength(10)]
    public string? PhoneExtension { get; set; }

    [StringLength(100)]
    public string? Label { get; set; }

    public required bool IsPrimary { get; set; }

    public required bool IsActive { get; set; }
}
