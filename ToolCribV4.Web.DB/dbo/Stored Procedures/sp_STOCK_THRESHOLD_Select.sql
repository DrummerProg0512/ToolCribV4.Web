
CREATE PROCEDURE [dbo].[sp_STOCK_THRESHOLD_Select]
    @threshold_id BIGINT = NULL,
    @item_id BIGINT = NULL,
    @location_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @threshold_id IS NOT NULL
    BEGIN
        SELECT [threshold_id], [item_id], [location_id], [minimum_quantity]
        FROM [dbo].[STOCK_THRESHOLD]
        WHERE [threshold_id] = @threshold_id;
        RETURN;
    END;
    SELECT [threshold_id], [item_id], [location_id], [minimum_quantity]
    FROM [dbo].[STOCK_THRESHOLD]
    WHERE (@item_id IS NULL OR [item_id] = @item_id)
      AND (@location_id IS NULL OR [location_id] = @location_id)
    ORDER BY [threshold_id];
END;
