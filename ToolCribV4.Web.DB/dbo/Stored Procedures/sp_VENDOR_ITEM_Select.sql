
CREATE PROCEDURE [dbo].[sp_VENDOR_ITEM_Select]
    @vendor_item_id BIGINT = NULL,
    @vendor_id BIGINT = NULL,
    @item_id BIGINT = NULL,
    @vendor_sku VARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @vendor_item_id IS NOT NULL
    BEGIN
        SELECT [vendor_item_id], [vendor_id], [item_id], [vendor_sku]
        FROM [dbo].[VENDOR_ITEM]
        WHERE [vendor_item_id] = @vendor_item_id;
        RETURN;
    END;
    SELECT [vendor_item_id], [vendor_id], [item_id], [vendor_sku]
    FROM [dbo].[VENDOR_ITEM]
    WHERE (@vendor_id IS NULL OR [vendor_id] = @vendor_id)
      AND (@item_id IS NULL OR [item_id] = @item_id)
      AND (@vendor_sku IS NULL OR [vendor_sku] = @vendor_sku)
    ORDER BY [vendor_item_id];
END;
