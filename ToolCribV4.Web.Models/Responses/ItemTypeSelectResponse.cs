using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ItemTypeSelectResponse : BaseResponse
{
    public List<ItemType> ItemTypes { get; set; } = new();
}
