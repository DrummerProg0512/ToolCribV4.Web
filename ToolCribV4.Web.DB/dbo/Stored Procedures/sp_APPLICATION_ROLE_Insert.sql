
CREATE PROCEDURE [dbo].[sp_APPLICATION_ROLE_Insert]
    @role_name NVARCHAR(100),
    @description NVARCHAR(300),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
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
        INSERT INTO [dbo].[APPLICATION_ROLE]
        ([role_name], [description])
        VALUES (@role_name, @description);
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
