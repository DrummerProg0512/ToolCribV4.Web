namespace ToolCribV4.Web.Models.DTOs;

public sealed class OrgUnit
{
    public long OrgUnitID { get; set; }

    public string Name { get; set; } = string.Empty;

    public string Kind { get; set; } = string.Empty;
}
