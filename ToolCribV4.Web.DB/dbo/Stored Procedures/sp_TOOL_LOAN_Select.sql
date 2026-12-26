
CREATE PROCEDURE [dbo].[sp_TOOL_LOAN_Select]
    @loan_id BIGINT = NULL,
    @tool_id BIGINT = NULL,
    @borrower_user_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @loan_id IS NOT NULL
    BEGIN
        SELECT [loan_id], [tool_id], [borrower_user_id], [issued_at], [issue_condition], [returned_at], [return_condition]
        FROM [dbo].[TOOL_LOAN]
        WHERE [loan_id] = @loan_id;
        RETURN;
    END;
    SELECT [loan_id], [tool_id], [borrower_user_id], [issued_at], [issue_condition], [returned_at], [return_condition]
    FROM [dbo].[TOOL_LOAN]
    WHERE (@tool_id IS NULL OR [tool_id] = @tool_id)
      AND (@borrower_user_id IS NULL OR [borrower_user_id] = @borrower_user_id)
    ORDER BY [loan_id];
END;
