
CREATE PROCEDURE [dbo].[sp_CATALOG_ITEM_ATTACHMENT_Update]
    @catalog_item_attachment_id BIGINT,
    @item_id BIGINT,
    @file_id BIGINT,
    @attachment_kind VARCHAR(30),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @catalog_item_attachment_id IS NULL OR @catalog_item_attachment_id <= 0
    BEGIN
        RAISERROR(N'catalog_item_attachment_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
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
        UPDATE [dbo].[CATALOG_ITEM_ATTACHMENT]
        SET [item_id] = @item_id,
            [file_id] = @file_id,
            [attachment_kind] = @attachment_kind
        WHERE [catalog_item_attachment_id] = @catalog_item_attachment_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'CATALOG_ITEM_ATTACHMENT row not found.', 16, 1);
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
