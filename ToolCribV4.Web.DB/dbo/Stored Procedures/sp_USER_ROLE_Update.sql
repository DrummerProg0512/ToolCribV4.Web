
CREATE PROCEDURE [dbo].[sp_USER_ROLE_Update]
    @user_id BIGINT,
    @role_id BIGINT,
    @NewRoleID BIGINT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @user_id IS NULL OR @user_id <= 0
    BEGIN
        RAISERROR(N'user_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @role_id IS NULL OR @role_id <= 0
    BEGIN
        RAISERROR(N'role_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @NewRoleID IS NULL OR @NewRoleID <= 0
    BEGIN
        RAISERROR(N'NewRoleID is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[APPLICATION_ROLE] WHERE [role_id] = @NewRoleID)
            RAISERROR(N'NewRoleID does not reference an existing APPLICATION_ROLE row.', 16, 1);
        UPDATE [dbo].[USER_ROLE] SET [role_id] = @NewRoleID
        WHERE [user_id] = @user_id AND [role_id] = @role_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'USER_ROLE row missing, conflicting, or protected from this update.', 16, 1);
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
