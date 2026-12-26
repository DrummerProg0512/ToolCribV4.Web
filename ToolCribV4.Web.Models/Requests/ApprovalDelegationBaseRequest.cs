using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class ApprovalDelegationBaseRequest : IValidatableObject
{
    public required long DelegatorUserID { get; set; }

    public required long DelegateUserID { get; set; }

    public required DateTime EffectiveFrom { get; set; }

    public DateTime? EffectiveTo { get; set; }

    public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        if (DelegatorUserID == DelegateUserID)
        {
            yield return new ValidationResult(
                "The delegator and delegate must be different users.",
                new[] { nameof(DelegatorUserID), nameof(DelegateUserID) });
        }

        if (EffectiveTo.HasValue && EffectiveTo.Value.Date < EffectiveFrom.Date)
        {
            yield return new ValidationResult(
                "EffectiveTo cannot be earlier than EffectiveFrom.",
                new[] { nameof(EffectiveFrom), nameof(EffectiveTo) });
        }
    }
}
