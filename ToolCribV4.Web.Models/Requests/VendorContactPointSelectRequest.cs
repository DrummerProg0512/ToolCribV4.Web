using System.ComponentModel.DataAnnotations;

namespace ToolCribV4.Web.Models.Requests;

public sealed class VendorContactPointSelectRequest
{
    // When ContactPointID is supplied, the other filters are ignored.
    public long? ContactPointID { get; set; }

    public long? VendorID { get; set; }

    [StringLength(20)]
    public string? ContactType { get; set; }

    public bool? IsPrimary { get; set; }

    public bool? IsActive { get; set; }
}
