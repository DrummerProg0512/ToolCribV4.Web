
CREATE PROCEDURE [dbo].[sp_STOCK_THRESHOLD_Update]
    @threshold_id BIGINT,
    @item_id BIGINT,
    @location_id BIGINT,
    @minimum_quantity DECIMAL(19,4),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @threshold_id IS NULL OR @threshold_id <= 0
    BEGIN
        RAISERROR(N'threshold_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @item_id IS NULL OR @item_id <= 0
    BEGIN
        RAISERROR(N'item_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @location_id IS NULL OR @location_id <= 0
    BEGIN
        RAISERROR(N'location_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @minimum_quantity IS NULL
    BEGIN
        RAISERROR(N'minimum_quantity is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATALOG_ITEM] WHERE [item_id] = @item_id)
            RAISERROR(N'item_id does not reference an existing CATALOG_ITEM row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[LOCATION] WHERE [location_id] = @location_id)
            RAISERROR(N'location_id does not reference an existing LOCATION row.', 16, 1);
        UPDATE [dbo].[STOCK_THRESHOLD]
        SET [item_id] = @item_id,
            [location_id] = @location_id,
            [minimum_quantity] = @minimum_quantity
        WHERE [threshold_id] = @threshold_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'STOCK_THRESHOLD row missing, conflicting, or protected from this update.', 16, 1);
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
