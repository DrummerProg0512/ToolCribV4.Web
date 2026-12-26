
CREATE PROCEDURE [dbo].[sp_REQUEST_STATUS_Update]
    @status_code VARCHAR(30),
    @label VARCHAR(100),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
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
        UPDATE [dbo].[REQUEST_STATUS]
        SET [label] = @label
        WHERE [status_code] = @status_code;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'REQUEST_STATUS row missing, conflicting, or protected from this update.', 16, 1);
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
