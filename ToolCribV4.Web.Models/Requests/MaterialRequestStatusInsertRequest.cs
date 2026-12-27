using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class MaterialRequestStatusInsertRequest
{
    public required short StatusID { get; set; }

    [Required]
    [StringLength(50)]
    public required string Name { get; set; }
}
