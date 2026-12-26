
CREATE PROCEDURE [dbo].[sp_TOOL_CONDITION_ATTACHMENT_Insert]
    @history_id BIGINT,
    @file_id BIGINT,
    @attachment_kind VARCHAR(30),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @history_id IS NULL OR @history_id <= 0
    BEGIN
        RAISERROR(N'history_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @file_id IS NULL OR @file_id <= 0
    BEGIN
        RAISERROR(N'file_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @attachment_kind IS NULL
    BEGIN
        RAISERROR(N'attachment_kind is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[TOOL_CONDITION_HISTORY] WHERE [history_id] = @history_id)
            RAISERROR(N'history_id does not reference an existing TOOL_CONDITION_HISTORY row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[FILE_METADATA] WHERE [file_id] = @file_id)
            RAISERROR(N'file_id does not reference an existing FILE_METADATA row.', 16, 1);
        INSERT INTO [dbo].[TOOL_CONDITION_ATTACHMENT]
        ([history_id], [file_id], [attachment_kind])
        VALUES (@history_id, @file_id, @attachment_kind);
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
