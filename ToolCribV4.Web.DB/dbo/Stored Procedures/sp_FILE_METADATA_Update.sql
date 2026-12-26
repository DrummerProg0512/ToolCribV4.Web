
CREATE PROCEDURE [dbo].[sp_FILE_METADATA_Update]
    @file_id BIGINT,
    @storage_key VARCHAR(500),
    @filename VARCHAR(255),
    @media_type VARCHAR(255),
    @size BIGINT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @file_id IS NULL OR @file_id <= 0
    BEGIN
        RAISERROR(N'file_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @storage_key IS NULL
    BEGIN
        RAISERROR(N'storage_key is required.', 16, 1);
        RETURN -1;
    END;
    IF @filename IS NULL
    BEGIN
        RAISERROR(N'filename is required.', 16, 1);
        RETURN -1;
    END;
    IF @media_type IS NULL
    BEGIN
        RAISERROR(N'media_type is required.', 16, 1);
        RETURN -1;
    END;
    IF @size IS NULL
    BEGIN
        RAISERROR(N'size is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        UPDATE [dbo].[FILE_METADATA]
        SET [storage_key] = @storage_key,
            [filename] = @filename,
            [media_type] = @media_type,
            [size] = @size
        WHERE [file_id] = @file_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'FILE_METADATA row not found.', 16, 1);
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
