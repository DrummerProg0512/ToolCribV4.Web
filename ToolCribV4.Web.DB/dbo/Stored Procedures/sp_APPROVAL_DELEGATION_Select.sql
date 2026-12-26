
CREATE PROCEDURE [dbo].[sp_APPROVAL_DELEGATION_Select]
    @delegation_id BIGINT = NULL,
    @delegator_user_id BIGINT = NULL,
    @delegate_user_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @delegation_id IS NOT NULL
    BEGIN
        SELECT [delegation_id], [delegator_user_id], [delegate_user_id], [effective_from], [effective_to]
        FROM [dbo].[APPROVAL_DELEGATION]
        WHERE [delegation_id] = @delegation_id;
        RETURN;
    END;
    SELECT [delegation_id], [delegator_user_id], [delegate_user_id], [effective_from], [effective_to]
    FROM [dbo].[APPROVAL_DELEGATION]
    WHERE (@delegator_user_id IS NULL OR [delegator_user_id] = @delegator_user_id)
      AND (@delegate_user_id IS NULL OR [delegate_user_id] = @delegate_user_id)
    ORDER BY [delegation_id];
END;
