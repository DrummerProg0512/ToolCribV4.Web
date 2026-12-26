
CREATE PROCEDURE [dbo].[sp_FILE_METADATA_Insert]
    @storage_key VARCHAR(500),
    @filename VARCHAR(255),
    @media_type VARCHAR(255),
    @size BIGINT,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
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
        INSERT INTO [dbo].[FILE_METADATA]
        ([storage_key], [filename], [media_type], [size])
        VALUES (@storage_key, @filename, @media_type, @size);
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
