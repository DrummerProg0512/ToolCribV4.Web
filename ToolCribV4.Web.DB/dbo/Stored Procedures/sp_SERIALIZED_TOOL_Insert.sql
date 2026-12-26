
CREATE PROCEDURE [dbo].[sp_SERIALIZED_TOOL_Insert]
    @item_id BIGINT,
    @location_id BIGINT,
    @serial_number VARCHAR(100),
    @status VARCHAR(30),
    @current_condition VARCHAR(200),
    @acquisition_layer_id BIGINT,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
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
    IF @serial_number IS NULL
    BEGIN
        RAISERROR(N'serial_number is required.', 16, 1);
        RETURN -1;
    END;
    IF @status IS NULL
    BEGIN
        RAISERROR(N'status is required.', 16, 1);
        RETURN -1;
    END;
    IF @current_condition IS NULL
    BEGIN
        RAISERROR(N'current_condition is required.', 16, 1);
        RETURN -1;
    END;
    IF @acquisition_layer_id IS NULL OR @acquisition_layer_id <= 0
    BEGIN
        RAISERROR(N'acquisition_layer_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATALOG_ITEM] WHERE [item_id] = @item_id)
            RAISERROR(N'item_id does not reference an existing CATALOG_ITEM row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[LOCATION] WHERE [location_id] = @location_id)
            RAISERROR(N'location_id does not reference an existing LOCATION row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[ACQUISITION_LAYER] WHERE [layer_id] = @acquisition_layer_id)
            RAISERROR(N'acquisition_layer_id does not reference an existing ACQUISITION_LAYER row.', 16, 1);
        INSERT INTO [dbo].[SERIALIZED_TOOL]
        ([item_id], [location_id], [serial_number], [status], [current_condition], [acquisition_layer_id], [condition_version])
        VALUES (@item_id, @location_id, @serial_number, @status, @current_condition, @acquisition_layer_id, 0);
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
