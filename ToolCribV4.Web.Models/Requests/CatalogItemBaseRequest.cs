using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class CatalogItemBaseRequest
{
    public required long CategoryID { get; set; }

    public required long TypeID { get; set; }

    public required long BrandID { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(500)]
    public required string Description { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string UnitOfMeasure { get; set; }
}
