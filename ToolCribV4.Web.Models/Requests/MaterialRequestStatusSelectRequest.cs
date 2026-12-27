using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class MaterialRequestStatusSelectRequest
{
    // When StatusID is supplied, Name is ignored.
    public short? StatusID { get; set; }

    [StringLength(50)]
    public string? Name { get; set; }
}
