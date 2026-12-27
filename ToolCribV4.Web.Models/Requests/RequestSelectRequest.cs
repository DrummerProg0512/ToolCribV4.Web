using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class RequestSelectRequest
{
    // When RequestID is supplied, the procedure ignores the other filters.
    public long? RequestID { get; set; }

    public long? RequesterUserID { get; set; }

    public long? OrgUnitID { get; set; }

    [StringLength(30)]
    public string? CurrentStatus { get; set; }
}
