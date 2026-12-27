using ToolCribV4.Web.Models.DTOs;

namespace ToolCribV4.Web.Models.Responses;

public sealed class ToolLoanSelectResponse : BaseResponse
{
    public List<ToolLoan> ToolLoans { get; set; } = new();
}
