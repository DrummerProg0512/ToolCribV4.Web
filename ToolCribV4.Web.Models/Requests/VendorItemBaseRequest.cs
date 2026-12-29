using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class VendorItemBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long VendorID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long ItemID { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(100)]
    public required string VendorSku { get; set; }
}
