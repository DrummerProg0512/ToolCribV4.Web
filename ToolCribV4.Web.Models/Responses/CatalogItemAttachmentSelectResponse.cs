using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class CatalogItemAttachmentSelectResponse : BaseResponse
{
    public List<CatalogItemAttachment> CatalogItemAttachments { get; set; } = new();
}
