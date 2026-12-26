using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class ApprovalRuleBaseRequest : IValidatableObject
{
    public required long PolicyID { get; set; }

    [Range(typeof(long), "0", "9223372036854775807")]
    public required long MinCents { get; set; }

    public long? MaxCents { get; set; }

    [Required(AllowEmptyStrings = true)]
    [StringLength(30)]
    public required string ApproverRole { get; set; }

    public required DateTime EffectiveFrom { get; set; }

    public DateTime? EffectiveTo { get; set; }

    public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        if (MaxCents.HasValue && MaxCents.Value < MinCents)
        {
            yield return new ValidationResult(
                "MaxCents cannot be less than MinCents.",
                new[] { nameof(MinCents), nameof(MaxCents) });
        }

        if (EffectiveTo.HasValue && EffectiveTo.Value.Date < EffectiveFrom.Date)
        {
            yield return new ValidationResult(
                "EffectiveTo cannot be earlier than EffectiveFrom.",
                new[] { nameof(EffectiveFrom), nameof(EffectiveTo) });
        }
    }
}
