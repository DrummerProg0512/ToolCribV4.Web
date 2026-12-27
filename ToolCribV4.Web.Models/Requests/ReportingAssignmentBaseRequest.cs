using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public abstract class ReportingAssignmentBaseRequest : IValidatableObject
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long SubjectUserID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long ApproverUserID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public long? OrgUnitID { get; set; }

    [Required]
    [StringLength(30)]
    public required string Role { get; set; }

    public required DateTime EffectiveFrom { get; set; }

    public DateTime? EffectiveTo { get; set; }

    public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        if (EffectiveTo.HasValue && EffectiveTo.Value.Date < EffectiveFrom.Date)
        {
            yield return new ValidationResult(
                "EffectiveTo cannot be earlier than EffectiveFrom.",
                new[] { nameof(EffectiveFrom), nameof(EffectiveTo) });
        }
    }
}
