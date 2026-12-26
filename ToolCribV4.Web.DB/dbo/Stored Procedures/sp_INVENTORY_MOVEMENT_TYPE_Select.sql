
CREATE PROCEDURE [dbo].[sp_INVENTORY_MOVEMENT_TYPE_Select]
    @inventory_movement_type_id BIGINT = NULL,
    @code VARCHAR(30) = NULL,
    @is_active BIT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @inventory_movement_type_id IS NOT NULL
    BEGIN
        SELECT [inventory_movement_type_id], [code], [description], [is_active]
        FROM [dbo].[INVENTORY_MOVEMENT_TYPE]
        WHERE [inventory_movement_type_id] = @inventory_movement_type_id;
        RETURN;
    END;
    SELECT [inventory_movement_type_id], [code], [description], [is_active]
    FROM [dbo].[INVENTORY_MOVEMENT_TYPE]
    WHERE (@code IS NULL OR [code] = @code)
      AND (@is_active IS NULL OR [is_active] = @is_active)
    ORDER BY [inventory_movement_type_id];
END;
