
CREATE PROCEDURE [dbo].[sp_APPROVAL_STEP_Update]
    @approval_id BIGINT,
    @request_id BIGINT,
    @rule_id BIGINT,
    @assigned_user_id BIGINT,
    @acted_by_user_id BIGINT,
    @delegation_id BIGINT,
    @decision VARCHAR(30),
    @decided_at DATETIME2(7),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @approval_id IS NULL OR @approval_id <= 0
    BEGIN
        RAISERROR(N'approval_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @request_id IS NULL
    BEGIN
        RAISERROR(N'request_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @rule_id IS NULL
    BEGIN
        RAISERROR(N'rule_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @assigned_user_id IS NULL
    BEGIN
        RAISERROR(N'assigned_user_id is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[REQUEST] WHERE [request_id] = @request_id)
            RAISERROR(N'request_id does not reference an existing REQUEST row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[APPROVAL_RULE] WHERE [rule_id] = @rule_id)
            RAISERROR(N'rule_id does not reference an existing APPROVAL_RULE row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @assigned_user_id)
            RAISERROR(N'assigned_user_id does not reference an existing USER row.', 16, 1);
        IF @acted_by_user_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @acted_by_user_id)
            RAISERROR(N'acted_by_user_id does not reference an existing USER row.', 16, 1);
        IF @delegation_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM [dbo].[APPROVAL_DELEGATION] WHERE [delegation_id] = @delegation_id)
            RAISERROR(N'delegation_id does not reference an existing APPROVAL_DELEGATION row.', 16, 1);
        UPDATE [dbo].[APPROVAL_STEP]
        SET [request_id] = @request_id,
            [rule_id] = @rule_id,
            [assigned_user_id] = @assigned_user_id,
            [acted_by_user_id] = @acted_by_user_id,
            [delegation_id] = @delegation_id,
            [decision] = @decision,
            [decided_at] = @decided_at
        WHERE [approval_id] = @approval_id AND [decision] IS NULL AND [decided_at] IS NULL;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'APPROVAL_STEP row not found or decision already recorded.', 16, 1);
        RETURN 0;
    END TRY
    BEGIN CATCH
        SET @RowsAffected = 0;
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
