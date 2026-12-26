
CREATE PROCEDURE [dbo].[sp_APPROVAL_RULE_Select]
    @rule_id BIGINT = NULL,
    @policy_id BIGINT = NULL,
    @approver_role VARCHAR(30) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @rule_id IS NOT NULL
    BEGIN
        SELECT [rule_id], [policy_id], [min_cents], [max_cents], [approver_role], [effective_from], [effective_to]
        FROM [dbo].[APPROVAL_RULE]
        WHERE [rule_id] = @rule_id;
        RETURN;
    END;
    SELECT [rule_id], [policy_id], [min_cents], [max_cents], [approver_role], [effective_from], [effective_to]
    FROM [dbo].[APPROVAL_RULE]
    WHERE (@policy_id IS NULL OR [policy_id] = @policy_id)
      AND (@approver_role IS NULL OR [approver_role] = @approver_role)
    ORDER BY [rule_id];
END;
