
CREATE PROCEDURE [dbo].[sp_APPROVAL_DELEGATION_Update]
    @delegation_id BIGINT,
    @delegator_user_id BIGINT,
    @delegate_user_id BIGINT,
    @effective_from DATE,
    @effective_to DATE,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @delegation_id IS NULL OR @delegation_id <= 0
    BEGIN
        RAISERROR(N'delegation_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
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
        UPDATE [dbo].[APPROVAL_DELEGATION]
        SET [delegator_user_id] = @delegator_user_id,
            [delegate_user_id] = @delegate_user_id,
            [effective_from] = @effective_from,
            [effective_to] = @effective_to
        WHERE [delegation_id] = @delegation_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'APPROVAL_DELEGATION row not found.', 16, 1);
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
