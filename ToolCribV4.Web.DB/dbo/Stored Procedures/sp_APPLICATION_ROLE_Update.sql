
CREATE PROCEDURE [dbo].[sp_APPLICATION_ROLE_Update]
    @role_id BIGINT,
    @role_name NVARCHAR(100),
    @description NVARCHAR(300),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @role_id IS NULL OR @role_id <= 0
    BEGIN
        RAISERROR(N'role_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @role_name IS NULL
    BEGIN
        RAISERROR(N'role_name is required.', 16, 1);
        RETURN -1;
    END;
    IF @description IS NULL
    BEGIN
        RAISERROR(N'description is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        UPDATE [dbo].[APPLICATION_ROLE]
        SET [role_name] = @role_name,
            [description] = @description
        WHERE [role_id] = @role_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'APPLICATION_ROLE row not found.', 16, 1);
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
