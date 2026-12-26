namespace ToolCribV4.Web.Models.DTOs;

public sealed class FileMetadata
{
    public long FileID { get; set; }

    public string StorageKey { get; set; } = string.Empty;

    public string FileName { get; set; } = string.Empty;

    public string MediaType { get; set; } = string.Empty;

    public long Size { get; set; }

    public DateTime UploadedAt { get; set; }
}
