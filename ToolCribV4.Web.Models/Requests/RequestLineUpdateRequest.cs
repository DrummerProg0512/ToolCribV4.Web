using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

// Full assignment: nullable cost and currency values can be cleared before submission.
public sealed class RequestLineUpdateRequest : IValidatableObject
{
    [Range(typeof(long), "1", "9223372036854775807")]
    public required long LineID { get; set; }

    [Range(typeof(decimal), "0", "999999999999999.9999", MinimumIsExclusive = true, ParseLimitsInInvariantCulture = true)]
    public required decimal Quantity { get; set; }

    [Range(typeof(decimal), "0", "99999999999999999.99", ParseLimitsInInvariantCulture = true)]
    public required decimal? SubmittedUnitCost { get; set; }

    [StringLength(3)]
    public required string? Currency { get; set; }

    [Range(typeof(decimal), "0", "99999999999999999.99", ParseLimitsInInvariantCulture = true)]
    public required decimal? SubmittedLineTotal { get; set; }

    [Range(typeof(decimal), "0", "999999999999999.9999", ParseLimitsInInvariantCulture = true)]
    public required decimal DeliveredQuantity { get; set; }

    [Range(typeof(decimal), "0", "999999999999999.9999", ParseLimitsInInvariantCulture = true)]
    public required decimal ExpectedDeliveredQuantity { get; set; }

    public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        if (DeliveredQuantity > Quantity)
        {
            yield return new ValidationResult("Delivered quantity cannot exceed quantity.", new[] { nameof(DeliveredQuantity), nameof(Quantity) });
        }
    }
}
