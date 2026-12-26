using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class CategorySelectRequest
{
    // When CategoryID is supplied, the procedure ignores the name filter.
    public long? CategoryID { get; set; }

    [StringLength(200)]
    public string? Name { get; set; }
}
