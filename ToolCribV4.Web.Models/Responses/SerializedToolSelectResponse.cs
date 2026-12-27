using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class SerializedToolSelectResponse : BaseResponse
{
    public List<SerializedTool> SerializedTools { get; set; } = new();
}
