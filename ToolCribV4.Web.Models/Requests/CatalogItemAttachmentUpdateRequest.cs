using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class CatalogItemAttachmentUpdateRequest : CatalogItemAttachmentBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public long CatalogItemAttachmentID { get; set; }
}
