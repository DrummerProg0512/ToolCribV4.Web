
CREATE PROCEDURE [dbo].[sp_REQUEST_ATTACHMENT_Insert]
    @request_id BIGINT,
    @file_id BIGINT,
    @line_id BIGINT = NULL,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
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
        INSERT INTO [dbo].[REQUEST_ATTACHMENT]
        ([request_id], [file_id], [line_id])
        VALUES (@request_id, @file_id, @line_id);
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
