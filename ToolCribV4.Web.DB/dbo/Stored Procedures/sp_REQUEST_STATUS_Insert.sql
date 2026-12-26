
CREATE PROCEDURE [dbo].[sp_REQUEST_STATUS_Insert]
    @status_code VARCHAR(30),
    @label VARCHAR(100),
    @NewStatusCode VARCHAR(30) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewStatusCode = NULL;
    IF @status_code IS NULL
    BEGIN
        RAISERROR(N'status_code is required.', 16, 1);
        RETURN -1;
    END;
    IF @label IS NULL
    BEGIN
        RAISERROR(N'label is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        INSERT INTO [dbo].[REQUEST_STATUS]
        ([status_code], [label])
        VALUES (@status_code, @label);
        SET @NewStatusCode = @status_code;
        RETURN 0;
    END TRY
    BEGIN CATCH
        SET @NewStatusCode = NULL;
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
