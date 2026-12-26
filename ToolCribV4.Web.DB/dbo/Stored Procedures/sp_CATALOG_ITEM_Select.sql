
CREATE PROCEDURE [dbo].[sp_CATALOG_ITEM_Select]
    @item_id BIGINT = NULL,
    @category_id BIGINT = NULL,
    @type_id BIGINT = NULL,
    @brand_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @item_id IS NOT NULL
    BEGIN
        SELECT [item_id], [category_id], [type_id], [brand_id], [description], [unit_of_measure]
        FROM [dbo].[CATALOG_ITEM]
        WHERE [item_id] = @item_id;
        RETURN;
    END;
    SELECT [item_id], [category_id], [type_id], [brand_id], [description], [unit_of_measure]
    FROM [dbo].[CATALOG_ITEM]
    WHERE (@category_id IS NULL OR [category_id] = @category_id)
      AND (@type_id IS NULL OR [type_id] = @type_id)
      AND (@brand_id IS NULL OR [brand_id] = @brand_id)
    ORDER BY [item_id];
END;
