
CREATE PROCEDURE [dbo].[sp_INVENTORY_MOVEMENT_Select]
    @movement_id BIGINT = NULL,
    @item_id BIGINT = NULL,
    @location_id BIGINT = NULL,
    @inventory_movement_type BIGINT = NULL,
    @procurement_line_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @movement_id IS NOT NULL
    BEGIN
        SELECT [movement_id], [item_id], [location_id], [tool_id], [loan_id], [line_id], [actor_user_id], [inventory_movement_type], [signed_quantity], [occurred_at], [procurement_line_id]
        FROM [dbo].[INVENTORY_MOVEMENT]
        WHERE [movement_id] = @movement_id;
        RETURN;
    END;
    SELECT [movement_id], [item_id], [location_id], [tool_id], [loan_id], [line_id], [actor_user_id], [inventory_movement_type], [signed_quantity], [occurred_at], [procurement_line_id]
    FROM [dbo].[INVENTORY_MOVEMENT]
    WHERE (@item_id IS NULL OR [item_id] = @item_id)
      AND (@location_id IS NULL OR [location_id] = @location_id)
      AND (@inventory_movement_type IS NULL OR [inventory_movement_type] = @inventory_movement_type)
      AND (@procurement_line_id IS NULL OR [procurement_line_id] = @procurement_line_id)
    ORDER BY [movement_id];
END;
