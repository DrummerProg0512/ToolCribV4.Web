
CREATE PROCEDURE [dbo].[sp_INVENTORY_BALANCE_Update]
    @balance_id BIGINT,
    @item_id BIGINT,
    @location_id BIGINT,
    @quantity_on_hand DECIMAL(19,4),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @balance_id IS NULL OR @balance_id <= 0
    BEGIN
        RAISERROR(N'balance_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @item_id IS NULL
    BEGIN
        RAISERROR(N'item_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @location_id IS NULL
    BEGIN
        RAISERROR(N'location_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @quantity_on_hand IS NULL
    BEGIN
        RAISERROR(N'quantity_on_hand is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATALOG_ITEM] WHERE [item_id] = @item_id)
            RAISERROR(N'item_id does not reference an existing CATALOG_ITEM row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[LOCATION] WHERE [location_id] = @location_id)
            RAISERROR(N'location_id does not reference an existing LOCATION row.', 16, 1);
        UPDATE [dbo].[INVENTORY_BALANCE]
        SET [item_id] = @item_id,
            [location_id] = @location_id,
            [quantity_on_hand] = @quantity_on_hand
        WHERE [balance_id] = @balance_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'INVENTORY_BALANCE row not found.', 16, 1);
        RETURN 0;
    END TRY
    BEGIN CATCH
        SET @RowsAffected = 0;
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
