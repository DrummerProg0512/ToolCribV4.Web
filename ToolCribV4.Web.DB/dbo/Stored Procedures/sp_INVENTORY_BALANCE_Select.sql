
CREATE PROCEDURE [dbo].[sp_INVENTORY_BALANCE_Select]
    @balance_id BIGINT = NULL,
    @item_id BIGINT = NULL,
    @location_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @balance_id IS NOT NULL
    BEGIN
        SELECT [balance_id], [item_id], [location_id], [quantity_on_hand]
        FROM [dbo].[INVENTORY_BALANCE]
        WHERE [balance_id] = @balance_id;
        RETURN;
    END;
    SELECT [balance_id], [item_id], [location_id], [quantity_on_hand]
    FROM [dbo].[INVENTORY_BALANCE]
    WHERE (@item_id IS NULL OR [item_id] = @item_id)
      AND (@location_id IS NULL OR [location_id] = @location_id)
    ORDER BY [balance_id];
END;
