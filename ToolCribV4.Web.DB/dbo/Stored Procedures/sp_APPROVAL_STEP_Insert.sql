
CREATE PROCEDURE [dbo].[sp_APPROVAL_STEP_Insert]
    @request_id BIGINT,
    @rule_id BIGINT,
    @assigned_user_id BIGINT,
    @acted_by_user_id BIGINT = NULL,
    @delegation_id BIGINT = NULL,
    @decision VARCHAR(30) = NULL,
    @decided_at DATETIME2(7) = NULL,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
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
        INSERT INTO [dbo].[APPROVAL_STEP]
        ([request_id], [rule_id], [assigned_user_id], [acted_by_user_id], [delegation_id], [decision], [decided_at])
        VALUES (@request_id, @rule_id, @assigned_user_id, @acted_by_user_id, @delegation_id, @decision, @decided_at);
        SET @NewID = CONVERT(BIGINT, SCOPE_IDENTITY());
        RETURN 0;
    END TRY
    BEGIN CATCH
        SET @NewID = NULL;
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
