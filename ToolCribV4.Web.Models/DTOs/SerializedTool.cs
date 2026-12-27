namespace ToolCribV4.Web.Models.DTOs;

public sealed class SerializedTool
{
    public long ToolID { get; set; }

    public long ItemID { get; set; }

    public long LocationID { get; set; }

    public string SerialNumber { get; set; } = string.Empty;

    public string Status { get; set; } = string.Empty;

    public string CurrentCondition { get; set; } = string.Empty;

    public long ConditionVersion { get; set; }

    public long AcquisitionLayerID { get; set; }
}
