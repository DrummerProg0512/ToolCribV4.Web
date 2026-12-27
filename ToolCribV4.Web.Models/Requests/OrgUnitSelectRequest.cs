using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class OrgUnitSelectRequest
{
    // When OrgUnitID is supplied, the other filters are ignored.
    public long? OrgUnitID { get; set; }

    [StringLength(200)]
    public string? Name { get; set; }

    [StringLength(30)]
    public string? Kind { get; set; }
}
