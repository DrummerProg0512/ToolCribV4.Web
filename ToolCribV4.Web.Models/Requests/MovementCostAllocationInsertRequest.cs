using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class MovementCostAllocationInsertRequest : IValidatableObject
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long MovementID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public required long LayerID { get; set; }

    [Range(typeof(long), "1", "9223372036854775807")]
    public long? ReversesAllocationID { get; set; }

    [Range(typeof(decimal), "-999999999999999.9999", "999999999999999.9999", ParseLimitsInInvariantCulture = true)]
    public required decimal SignedQuantity { get; set; }

    public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        if (SignedQuantity == 0)
        {
            yield return new ValidationResult("Signed quantity must not be zero.", new[] { nameof(SignedQuantity) });
        }
    }
}
