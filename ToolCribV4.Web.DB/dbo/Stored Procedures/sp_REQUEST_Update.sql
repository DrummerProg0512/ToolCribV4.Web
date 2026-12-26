
CREATE PROCEDURE [dbo].[sp_REQUEST_Update]
    @request_id BIGINT,
    @current_status VARCHAR(30),
    @submitted_at DATETIME2(7),
    @ExpectedVersion BIGINT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @request_id IS NULL OR @request_id <= 0
    BEGIN
        RAISERROR(N'request_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @current_status IS NULL
    BEGIN
        RAISERROR(N'current_status is required.', 16, 1);
        RETURN -1;
    END;
    IF @ExpectedVersion IS NULL OR @ExpectedVersion < 0
    BEGIN
        RAISERROR(N'ExpectedVersion must be nonnegative.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[REQUEST_STATUS] WHERE [status_code] = @current_status)
            RAISERROR(N'current_status does not reference an existing REQUEST_STATUS row.', 16, 1);
        UPDATE [dbo].[REQUEST]
        SET [current_status] = @current_status,
            [submitted_at] = @submitted_at,
            [status_version] = [status_version] + CASE WHEN [current_status] COLLATE Latin1_General_100_BIN2 <> @current_status COLLATE Latin1_General_100_BIN2 OR DATALENGTH([current_status]) <> DATALENGTH(@current_status) THEN 1 ELSE 0 END
        WHERE [request_id] = @request_id AND [status_version] = @ExpectedVersion AND ([submitted_at] IS NULL OR [submitted_at] = @submitted_at);
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'REQUEST row missing, conflicting, or protected from this update.', 16, 1);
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
