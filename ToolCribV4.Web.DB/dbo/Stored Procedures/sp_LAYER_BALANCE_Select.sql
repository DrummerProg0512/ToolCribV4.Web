
CREATE PROCEDURE [dbo].[sp_LAYER_BALANCE_Select]
    @layer_balance_id BIGINT = NULL,
    @layer_id BIGINT = NULL,
    @location_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @layer_balance_id IS NOT NULL
    BEGIN
        SELECT [layer_balance_id], [layer_id], [location_id], [quantity_on_hand], [balance_version]
        FROM [dbo].[LAYER_BALANCE]
        WHERE [layer_balance_id] = @layer_balance_id;
        RETURN;
    END;
    SELECT [layer_balance_id], [layer_id], [location_id], [quantity_on_hand], [balance_version]
    FROM [dbo].[LAYER_BALANCE]
    WHERE (@layer_id IS NULL OR [layer_id] = @layer_id)
      AND (@location_id IS NULL OR [location_id] = @location_id)
    ORDER BY [layer_balance_id];
END;
