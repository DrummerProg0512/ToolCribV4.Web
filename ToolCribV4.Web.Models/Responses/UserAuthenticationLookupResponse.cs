using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class UserAuthenticationLookupResponse : BaseResponse
{
    public UserAuthenticationLookupResult? User { get; set; }
}
