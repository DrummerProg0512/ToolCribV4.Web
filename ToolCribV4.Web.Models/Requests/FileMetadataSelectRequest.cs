using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class FileMetadataSelectRequest
{
    // When FileID is supplied, the procedure ignores all other filters.
    public long? FileID { get; set; }

    [StringLength(255)]
    public string? FileName { get; set; }

    [StringLength(255)]
    public string? MediaType { get; set; }
}
