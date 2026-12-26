
CREATE PROCEDURE [dbo].[sp_TOOL_CONDITION_HISTORY_Select]
    @history_id BIGINT = NULL,
    @tool_id BIGINT = NULL,
    @loan_id BIGINT = NULL,
    @changed_by_user_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @history_id IS NOT NULL
    BEGIN
        SELECT [history_id], [tool_id], [previous_condition], [new_condition], [changed_by_user_id], [changed_at_utc], [loan_id], [reason], [condition_version]
        FROM [dbo].[TOOL_CONDITION_HISTORY]
        WHERE [history_id] = @history_id;
        RETURN;
    END;
    SELECT [history_id], [tool_id], [previous_condition], [new_condition], [changed_by_user_id], [changed_at_utc], [loan_id], [reason], [condition_version]
    FROM [dbo].[TOOL_CONDITION_HISTORY]
    WHERE (@tool_id IS NULL OR [tool_id] = @tool_id)
      AND (@loan_id IS NULL OR [loan_id] = @loan_id)
      AND (@changed_by_user_id IS NULL OR [changed_by_user_id] = @changed_by_user_id)
    ORDER BY [history_id];
END;
