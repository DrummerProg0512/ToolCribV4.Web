
CREATE PROCEDURE [dbo].[sp_MOVEMENT_COST_ALLOCATION_Insert]
    @movement_id BIGINT,
    @layer_id BIGINT,
    @reverses_allocation_id BIGINT = NULL,
    @signed_quantity DECIMAL(19,4),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @movement_id IS NULL OR @movement_id <= 0
    BEGIN
        RAISERROR(N'movement_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @layer_id IS NULL OR @layer_id <= 0
    BEGIN
        RAISERROR(N'layer_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @reverses_allocation_id IS NOT NULL AND @reverses_allocation_id <= 0
    BEGIN
        RAISERROR(N'reverses_allocation_id must be positive when supplied.', 16, 1);
        RETURN -1;
    END;
    IF @signed_quantity IS NULL
    BEGIN
        RAISERROR(N'signed_quantity is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[INVENTORY_MOVEMENT] WHERE [movement_id] = @movement_id)
            RAISERROR(N'movement_id does not reference an existing INVENTORY_MOVEMENT row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[ACQUISITION_LAYER] WHERE [layer_id] = @layer_id)
            RAISERROR(N'layer_id does not reference an existing ACQUISITION_LAYER row.', 16, 1);
        IF @reverses_allocation_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM [dbo].[MOVEMENT_COST_ALLOCATION] WHERE [allocation_id] = @reverses_allocation_id)
            RAISERROR(N'reverses_allocation_id does not reference an existing MOVEMENT_COST_ALLOCATION row.', 16, 1);
        INSERT INTO [dbo].[MOVEMENT_COST_ALLOCATION]
        ([movement_id], [layer_id], [reverses_allocation_id], [signed_quantity])
        VALUES (@movement_id, @layer_id, @reverses_allocation_id, @signed_quantity);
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
