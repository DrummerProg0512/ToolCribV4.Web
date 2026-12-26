
CREATE PROCEDURE [dbo].[sp_USER_ROLE_Insert]
    @user_id BIGINT,
    @role_id BIGINT
AS
BEGIN
    SET NOCOUNT ON;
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
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @user_id)
            RAISERROR(N'user_id does not reference an existing USER row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[APPLICATION_ROLE] WHERE [role_id] = @role_id)
            RAISERROR(N'role_id does not reference an existing APPLICATION_ROLE row.', 16, 1);
        INSERT INTO [dbo].[USER_ROLE]
        ([user_id], [role_id])
        VALUES (@user_id, @role_id);
        RETURN 0;
    END TRY
    BEGIN CATCH
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
