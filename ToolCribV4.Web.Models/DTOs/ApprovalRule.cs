namespace ToolCribV4.Web.Models.DTOs;

public sealed class ApprovalRule
{
    public long RuleID { get; set; }

    public long PolicyID { get; set; }

    public long MinCents { get; set; }

    public long? MaxCents { get; set; }

    public string ApproverRole { get; set; } = string.Empty;

    public DateTime EffectiveFrom { get; set; }

    public DateTime? EffectiveTo { get; set; }
}
