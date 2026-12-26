
CREATE PROCEDURE [dbo].[sp_APPROVAL_STEP_Select]
    @approval_id BIGINT = NULL,
    @request_id BIGINT = NULL,
    @rule_id BIGINT = NULL,
    @assigned_user_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @approval_id IS NOT NULL
    BEGIN
        SELECT [approval_id], [request_id], [rule_id], [assigned_user_id], [acted_by_user_id], [delegation_id], [decision], [decided_at]
        FROM [dbo].[APPROVAL_STEP]
        WHERE [approval_id] = @approval_id;
        RETURN;
    END;
    SELECT [approval_id], [request_id], [rule_id], [assigned_user_id], [acted_by_user_id], [delegation_id], [decision], [decided_at]
    FROM [dbo].[APPROVAL_STEP]
    WHERE (@request_id IS NULL OR [request_id] = @request_id)
      AND (@rule_id IS NULL OR [rule_id] = @rule_id)
      AND (@assigned_user_id IS NULL OR [assigned_user_id] = @assigned_user_id)
    ORDER BY [approval_id];
END;
