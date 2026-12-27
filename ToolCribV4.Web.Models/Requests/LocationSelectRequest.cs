using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class LocationSelectRequest
{
    // When LocationID is supplied, the procedure ignores the name filter.
    public long? LocationID { get; set; }

    [StringLength(200)]
    public string? Name { get; set; }
}
