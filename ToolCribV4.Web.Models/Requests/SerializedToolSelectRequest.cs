using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class SerializedToolSelectRequest
{
    // When ToolID is supplied, the procedure ignores all other filters.
    public long? ToolID { get; set; }

    public long? ItemID { get; set; }

    public long? LocationID { get; set; }

    [StringLength(30)]
    public string? Status { get; set; }

    [StringLength(200)]
    public string? CurrentCondition { get; set; }
}
