using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

// This is a full update; null EffectiveTo clears the stored value.
public sealed class UserAffiliationUpdateRequest : UserAffiliationBaseRequest
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long AffiliationID { get; set; }
}
