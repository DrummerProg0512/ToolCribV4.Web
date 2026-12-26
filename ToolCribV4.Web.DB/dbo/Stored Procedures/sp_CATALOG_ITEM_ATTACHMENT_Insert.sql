
CREATE PROCEDURE [dbo].[sp_CATALOG_ITEM_ATTACHMENT_Insert]
    @item_id BIGINT,
    @file_id BIGINT,
    @attachment_kind VARCHAR(30),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @item_id IS NULL
    BEGIN
        RAISERROR(N'item_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @file_id IS NULL
    BEGIN
        RAISERROR(N'file_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @attachment_kind IS NULL
    BEGIN
        RAISERROR(N'attachment_kind is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATALOG_ITEM] WHERE [item_id] = @item_id)
            RAISERROR(N'item_id does not reference an existing CATALOG_ITEM row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[FILE_METADATA] WHERE [file_id] = @file_id)
            RAISERROR(N'file_id does not reference an existing FILE_METADATA row.', 16, 1);
        INSERT INTO [dbo].[CATALOG_ITEM_ATTACHMENT]
        ([item_id], [file_id], [attachment_kind])
        VALUES (@item_id, @file_id, @attachment_kind);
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
