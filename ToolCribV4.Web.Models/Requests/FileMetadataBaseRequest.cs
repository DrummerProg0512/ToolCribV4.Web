using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class FileMetadataBaseRequest
{
    [Required(AllowEmptyStrings = true)]
    [StringLength(500)]
    public required string StorageKey { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(255)]
    public required string FileName { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(255)]
    public required string MediaType { get; set; }

    [Range(typeof(long), "0", "9223372036854775807")]
    public required long Size { get; set; }
}
