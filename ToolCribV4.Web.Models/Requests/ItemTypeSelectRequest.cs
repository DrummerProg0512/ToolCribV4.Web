using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class ItemTypeSelectRequest
{
    // When TypeID is supplied, the procedure ignores all other filters.
    public long? TypeID { get; set; }

    [StringLength(200)]
    public string? Name { get; set; }

    [StringLength(30)]
    public string? TrackingKind { get; set; }
}
