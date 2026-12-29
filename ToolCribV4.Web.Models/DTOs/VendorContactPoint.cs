namespace ToolCribV4.Web.Models.DTOs;

public sealed class VendorContactPoint
{
    public long ContactPointID { get; set; }

    public long VendorID { get; set; }

    public string ContactType { get; set; } = string.Empty;

    public string ContactValue { get; set; } = string.Empty;

    public string? PhoneExtension { get; set; }

    public string? Label { get; set; }

    public bool IsPrimary { get; set; }

    public bool IsActive { get; set; }
}
