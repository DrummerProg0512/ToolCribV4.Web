
CREATE PROCEDURE [dbo].[sp_TOOL_CONDITION_ATTACHMENT_Select]
    @tool_condition_attachment_id BIGINT = NULL,
    @history_id BIGINT = NULL,
    @file_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @tool_condition_attachment_id IS NOT NULL
    BEGIN
        SELECT [tool_condition_attachment_id], [history_id], [file_id], [attachment_kind]
        FROM [dbo].[TOOL_CONDITION_ATTACHMENT]
        WHERE [tool_condition_attachment_id] = @tool_condition_attachment_id;
        RETURN;
    END;
    SELECT [tool_condition_attachment_id], [history_id], [file_id], [attachment_kind]
    FROM [dbo].[TOOL_CONDITION_ATTACHMENT]
    WHERE (@history_id IS NULL OR [history_id] = @history_id)
      AND (@file_id IS NULL OR [file_id] = @file_id)
    ORDER BY [tool_condition_attachment_id];
END;
