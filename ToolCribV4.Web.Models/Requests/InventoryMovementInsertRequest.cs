using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class InventoryMovementInsertRequest : IValidatableObject
{
    public required long ItemID { get; set; }

    public required long LocationID { get; set; }

    public long? ToolID { get; set; }

    public long? LoanID { get; set; }

    public long? LineID { get; set; }

    public required long ActorUserID { get; set; }

    public required long InventoryMovementType { get; set; }

    [Range(typeof(decimal), "-999999999999999.9999", "999999999999999.9999", ParseLimitsInInvariantCulture = true)]
    public required decimal SignedQuantity { get; set; }

    public long? ProcurementLineID { get; set; }

    public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        if (SignedQuantity == 0)
        {
            yield return new ValidationResult("Signed quantity must not be zero.", new[] { nameof(SignedQuantity) });
        }

        if (LoanID.HasValue && !ToolID.HasValue)
        {
            yield return new ValidationResult("A tool is required when a loan is specified.", new[] { nameof(LoanID), nameof(ToolID) });
        }
    }
}
