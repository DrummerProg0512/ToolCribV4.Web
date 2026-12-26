
CREATE PROCEDURE [dbo].[sp_LAYER_BALANCE_Update]
    @layer_balance_id BIGINT,
    @layer_id BIGINT,
    @location_id BIGINT,
    @quantity_on_hand DECIMAL(19,4),
    @ExpectedVersion BIGINT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @layer_balance_id IS NULL OR @layer_balance_id <= 0
    BEGIN
        RAISERROR(N'layer_balance_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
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
    IF @ExpectedVersion IS NULL OR @ExpectedVersion < 0
    BEGIN
        RAISERROR(N'ExpectedVersion must be nonnegative.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[ACQUISITION_LAYER] WHERE [layer_id] = @layer_id)
            RAISERROR(N'layer_id does not reference an existing ACQUISITION_LAYER row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[LOCATION] WHERE [location_id] = @location_id)
            RAISERROR(N'location_id does not reference an existing LOCATION row.', 16, 1);
        UPDATE [dbo].[LAYER_BALANCE]
        SET [layer_id] = @layer_id,
            [location_id] = @location_id,
            [quantity_on_hand] = @quantity_on_hand,
            [balance_version] = [balance_version] + 1
        WHERE [layer_balance_id] = @layer_balance_id AND [balance_version] = @ExpectedVersion;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'LAYER_BALANCE row not found or version conflict.', 16, 1);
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
