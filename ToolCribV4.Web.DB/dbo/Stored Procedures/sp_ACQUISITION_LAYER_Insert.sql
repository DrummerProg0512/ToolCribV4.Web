
CREATE PROCEDURE [dbo].[sp_ACQUISITION_LAYER_Insert]
    @item_id BIGINT,
    @origin_movement_id BIGINT,
    @unit_cost DECIMAL(19,4),
    @currency CHAR(3),
    @acquired_quantity DECIMAL(19,4),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @item_id IS NULL
    BEGIN
        RAISERROR(N'item_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @origin_movement_id IS NULL
    BEGIN
        RAISERROR(N'origin_movement_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @unit_cost IS NULL
    BEGIN
        RAISERROR(N'unit_cost is required.', 16, 1);
        RETURN -1;
    END;
    IF @currency IS NULL
    BEGIN
        RAISERROR(N'currency is required.', 16, 1);
        RETURN -1;
    END;
    IF @acquired_quantity IS NULL
    BEGIN
        RAISERROR(N'acquired_quantity is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATALOG_ITEM] WHERE [item_id] = @item_id)
            RAISERROR(N'item_id does not reference an existing CATALOG_ITEM row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[INVENTORY_MOVEMENT] WHERE [movement_id] = @origin_movement_id)
            RAISERROR(N'origin_movement_id does not reference an existing INVENTORY_MOVEMENT row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[INVENTORY_MOVEMENT]
                       WHERE [movement_id] = @origin_movement_id AND [item_id] = @item_id)
            RAISERROR(N'origin_movement_id must refer to the same item.', 16, 1);
        INSERT INTO [dbo].[ACQUISITION_LAYER]
        ([item_id], [origin_movement_id], [unit_cost], [currency], [acquired_quantity])
        VALUES (@item_id, @origin_movement_id, @unit_cost, @currency, @acquired_quantity);
        SET @NewID = CONVERT(BIGINT, SCOPE_IDENTITY());
        RETURN 0;
    END TRY
    BEGIN CATCH
        SET @NewID = NULL;
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
