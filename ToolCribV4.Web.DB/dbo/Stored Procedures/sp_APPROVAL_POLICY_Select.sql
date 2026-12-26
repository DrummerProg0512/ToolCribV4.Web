
CREATE PROCEDURE [dbo].[sp_APPROVAL_POLICY_Select]
    @policy_id BIGINT = NULL,
    @name VARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @policy_id IS NOT NULL
    BEGIN
        SELECT [policy_id], [name], [effective_from], [effective_to]
        FROM [dbo].[APPROVAL_POLICY]
        WHERE [policy_id] = @policy_id;
        RETURN;
    END;
    SELECT [policy_id], [name], [effective_from], [effective_to]
    FROM [dbo].[APPROVAL_POLICY]
    WHERE (@name IS NULL OR [name] = @name)
    ORDER BY [policy_id];
END;
