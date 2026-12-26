using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class UserSelectRequest
{
    // When UserID is supplied, the procedure ignores all other filters.
    public long? UserID { get; set; }

    [StringLength(100)]
    public string? LoginName { get; set; }

    [StringLength(320)]
    public string? Email { get; set; }

    public bool? IsActive { get; set; }
}
