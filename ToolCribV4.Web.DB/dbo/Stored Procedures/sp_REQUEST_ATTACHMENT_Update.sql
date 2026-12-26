
CREATE PROCEDURE [dbo].[sp_REQUEST_ATTACHMENT_Update]
    @attachment_id BIGINT,
    @request_id BIGINT,
    @file_id BIGINT,
    @line_id BIGINT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @attachment_id IS NULL OR @attachment_id <= 0
    BEGIN
        RAISERROR(N'attachment_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @request_id IS NULL OR @request_id <= 0
    BEGIN
        RAISERROR(N'request_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @file_id IS NULL OR @file_id <= 0
    BEGIN
        RAISERROR(N'file_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @line_id IS NOT NULL AND @line_id <= 0
    BEGIN
        RAISERROR(N'line_id must be positive when supplied.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[REQUEST] WHERE [request_id] = @request_id)
            RAISERROR(N'request_id does not reference an existing REQUEST row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[FILE_METADATA] WHERE [file_id] = @file_id)
            RAISERROR(N'file_id does not reference an existing FILE_METADATA row.', 16, 1);
        IF @line_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM [dbo].[REQUEST_LINE] WHERE [line_id] = @line_id)
            RAISERROR(N'line_id does not reference an existing REQUEST_LINE row.', 16, 1);
        UPDATE [dbo].[REQUEST_ATTACHMENT]
        SET [request_id] = @request_id,
            [file_id] = @file_id,
            [line_id] = @line_id
        WHERE [attachment_id] = @attachment_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'REQUEST_ATTACHMENT row missing, conflicting, or protected from this update.', 16, 1);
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
