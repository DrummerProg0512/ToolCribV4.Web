using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class ApprovalPolicySelectRequest
{
    // When PolicyID is supplied, the procedure ignores the name filter.
    public long? PolicyID { get; set; }

    [StringLength(200)]
    public string? Name { get; set; }
}
