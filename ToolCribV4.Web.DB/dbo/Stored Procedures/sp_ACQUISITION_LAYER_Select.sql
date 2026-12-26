
CREATE PROCEDURE [dbo].[sp_ACQUISITION_LAYER_Select]
    @layer_id BIGINT = NULL,
    @item_id BIGINT = NULL,
    @origin_movement_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @layer_id IS NOT NULL
    BEGIN
        SELECT [layer_id], [item_id], [origin_movement_id], [unit_cost], [currency], [acquired_quantity], [acquired_at_utc]
        FROM [dbo].[ACQUISITION_LAYER]
        WHERE [layer_id] = @layer_id;
        RETURN;
    END;
    SELECT [layer_id], [item_id], [origin_movement_id], [unit_cost], [currency], [acquired_quantity], [acquired_at_utc]
    FROM [dbo].[ACQUISITION_LAYER]
    WHERE (@item_id IS NULL OR [item_id] = @item_id)
      AND (@origin_movement_id IS NULL OR [origin_movement_id] = @origin_movement_id)
    ORDER BY [layer_id];
END;
