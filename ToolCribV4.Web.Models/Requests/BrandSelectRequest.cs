using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class BrandSelectRequest
{
    // When BrandID is supplied, the procedure ignores the name filter.
    public long? BrandID { get; set; }

    [StringLength(200)]
    public string? Name { get; set; }
}
