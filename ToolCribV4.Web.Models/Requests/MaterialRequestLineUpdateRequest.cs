using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

// This is a full update: null quoted values and line notes clear the stored values.
public sealed class MaterialRequestLineUpdateRequest : MaterialRequestLineBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long MaterialRequestLineID { get; set; }
}
