using System.Text.Json.Serialization;

namespace ToolCribV4.Web.Models.DTOs;

public sealed class UserAuthenticationLookupResult
{
    public long UserID { get; set; }

    [JsonIgnore]
    public string PasswordHash { get; set; } = string.Empty;
}
