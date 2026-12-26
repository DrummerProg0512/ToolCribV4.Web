
CREATE PROCEDURE [dbo].[sp_TOOL_CONDITION_ATTACHMENT_Update]
    @tool_condition_attachment_id BIGINT,
    @history_id BIGINT,
    @file_id BIGINT,
    @attachment_kind VARCHAR(30),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @tool_condition_attachment_id IS NULL OR @tool_condition_attachment_id <= 0
    BEGIN
        RAISERROR(N'tool_condition_attachment_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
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
        UPDATE [dbo].[TOOL_CONDITION_ATTACHMENT]
        SET [history_id] = @history_id,
            [file_id] = @file_id,
            [attachment_kind] = @attachment_kind
        WHERE [tool_condition_attachment_id] = @tool_condition_attachment_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'TOOL_CONDITION_ATTACHMENT row missing, conflicting, or protected from this update.', 16, 1);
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
