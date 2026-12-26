namespace ToolCribV4.Web.Models.DTOs;

public sealed class ApprovalPolicy
{
    public long PolicyID { get; set; }

    public string Name { get; set; } = string.Empty;

    public DateTime EffectiveFrom { get; set; }

    public DateTime? EffectiveTo { get; set; }
}
