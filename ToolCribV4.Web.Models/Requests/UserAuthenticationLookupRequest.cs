using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class UserAuthenticationLookupRequest
{
    [StringLength(100)]
    public string? LoginName { get; set; }
}
