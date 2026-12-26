
CREATE PROCEDURE [dbo].[sp_FILE_METADATA_Select]
    @file_id BIGINT = NULL,
    @filename VARCHAR(255) = NULL,
    @media_type VARCHAR(255) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @file_id IS NOT NULL
    BEGIN
        SELECT [file_id], [storage_key], [filename], [media_type], [size], [uploaded_at]
        FROM [dbo].[FILE_METADATA]
        WHERE [file_id] = @file_id;
        RETURN;
    END;
    SELECT [file_id], [storage_key], [filename], [media_type], [size], [uploaded_at]
    FROM [dbo].[FILE_METADATA]
    WHERE (@filename IS NULL OR [filename] = @filename)
      AND (@media_type IS NULL OR [media_type] = @media_type)
    ORDER BY [file_id];
END;
