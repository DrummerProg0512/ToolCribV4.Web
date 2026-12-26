using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class FileMetadataSelectResponse : BaseResponse
{
    public List<FileMetadata> Files { get; set; } = new();
}
