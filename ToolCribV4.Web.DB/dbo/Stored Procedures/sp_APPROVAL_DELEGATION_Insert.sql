
CREATE PROCEDURE [dbo].[sp_APPROVAL_DELEGATION_Insert]
    @delegator_user_id BIGINT,
    @delegate_user_id BIGINT,
    @effective_from DATE,
    @effective_to DATE = NULL,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @delegator_user_id IS NULL
    BEGIN
        RAISERROR(N'delegator_user_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @delegate_user_id IS NULL
    BEGIN
        RAISERROR(N'delegate_user_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @effective_from IS NULL
    BEGIN
        RAISERROR(N'effective_from is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @delegator_user_id)
            RAISERROR(N'delegator_user_id does not reference an existing USER row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @delegate_user_id)
            RAISERROR(N'delegate_user_id does not reference an existing USER row.', 16, 1);
        INSERT INTO [dbo].[APPROVAL_DELEGATION]
        ([delegator_user_id], [delegate_user_id], [effective_from], [effective_to])
        VALUES (@delegator_user_id, @delegate_user_id, @effective_from, @effective_to);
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
