
CREATE PROCEDURE [dbo].[sp_LAYER_BALANCE_Insert]
    @layer_id BIGINT,
    @location_id BIGINT,
    @quantity_on_hand DECIMAL(19,4),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @layer_id IS NULL
    BEGIN
        RAISERROR(N'layer_id is required.', 16, 1);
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
        IF NOT EXISTS (SELECT 1 FROM [dbo].[ACQUISITION_LAYER] WHERE [layer_id] = @layer_id)
            RAISERROR(N'layer_id does not reference an existing ACQUISITION_LAYER row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[LOCATION] WHERE [location_id] = @location_id)
            RAISERROR(N'location_id does not reference an existing LOCATION row.', 16, 1);
        INSERT INTO [dbo].[LAYER_BALANCE]
        ([layer_id], [location_id], [quantity_on_hand], [balance_version])
        VALUES (@layer_id, @location_id, @quantity_on_hand, 0);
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
