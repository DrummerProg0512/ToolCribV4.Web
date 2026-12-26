
CREATE PROCEDURE [dbo].[sp_CATALOG_ITEM_ATTACHMENT_Select]
    @catalog_item_attachment_id BIGINT = NULL,
    @item_id BIGINT = NULL,
    @file_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @catalog_item_attachment_id IS NOT NULL
    BEGIN
        SELECT [catalog_item_attachment_id], [item_id], [file_id], [attachment_kind]
        FROM [dbo].[CATALOG_ITEM_ATTACHMENT]
        WHERE [catalog_item_attachment_id] = @catalog_item_attachment_id;
        RETURN;
    END;
    SELECT [catalog_item_attachment_id], [item_id], [file_id], [attachment_kind]
    FROM [dbo].[CATALOG_ITEM_ATTACHMENT]
    WHERE (@item_id IS NULL OR [item_id] = @item_id)
      AND (@file_id IS NULL OR [file_id] = @file_id)
    ORDER BY [catalog_item_attachment_id];
END;
