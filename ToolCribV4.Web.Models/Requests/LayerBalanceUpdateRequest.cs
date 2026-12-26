using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class LayerBalanceUpdateRequest : LayerBalanceBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long LayerBalanceID { get; set; }

    [Range(typeof(long), "0", "9223372036854775807")]
    public required long ExpectedVersion { get; set; }
}
