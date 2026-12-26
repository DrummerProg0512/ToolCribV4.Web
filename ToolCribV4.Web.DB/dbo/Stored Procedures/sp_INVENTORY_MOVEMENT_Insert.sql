
CREATE PROCEDURE [dbo].[sp_INVENTORY_MOVEMENT_Insert]
    @item_id BIGINT,
    @location_id BIGINT,
    @tool_id BIGINT = NULL,
    @loan_id BIGINT = NULL,
    @line_id BIGINT = NULL,
    @actor_user_id BIGINT,
    @inventory_movement_type BIGINT,
    @signed_quantity DECIMAL(19,4),
    @procurement_line_id BIGINT = NULL,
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
    IF @location_id IS NULL
    BEGIN
        RAISERROR(N'location_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @actor_user_id IS NULL
    BEGIN
        RAISERROR(N'actor_user_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @inventory_movement_type IS NULL
    BEGIN
        RAISERROR(N'inventory_movement_type is required.', 16, 1);
        RETURN -1;
    END;
    IF @signed_quantity IS NULL
    BEGIN
        RAISERROR(N'signed_quantity is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATALOG_ITEM] WHERE [item_id] = @item_id)
            RAISERROR(N'item_id does not reference an existing CATALOG_ITEM row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[LOCATION] WHERE [location_id] = @location_id)
            RAISERROR(N'location_id does not reference an existing LOCATION row.', 16, 1);
        IF @tool_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM [dbo].[SERIALIZED_TOOL] WHERE [tool_id] = @tool_id)
            RAISERROR(N'tool_id does not reference an existing SERIALIZED_TOOL row.', 16, 1);
        IF @loan_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM [dbo].[TOOL_LOAN] WHERE [loan_id] = @loan_id)
            RAISERROR(N'loan_id does not reference an existing TOOL_LOAN row.', 16, 1);
        IF @line_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM [dbo].[REQUEST_LINE] WHERE [line_id] = @line_id)
            RAISERROR(N'line_id does not reference an existing REQUEST_LINE row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @actor_user_id)
            RAISERROR(N'actor_user_id does not reference an existing USER row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[INVENTORY_MOVEMENT_TYPE] WHERE [inventory_movement_type_id] = @inventory_movement_type)
            RAISERROR(N'inventory_movement_type does not reference an existing INVENTORY_MOVEMENT_TYPE row.', 16, 1);
        IF @procurement_line_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM [dbo].[MATERIAL_REQUEST_LINE] WHERE [material_request_line_id] = @procurement_line_id)
            RAISERROR(N'procurement_line_id does not reference an existing MATERIAL_REQUEST_LINE row.', 16, 1);
        INSERT INTO [dbo].[INVENTORY_MOVEMENT]
        ([item_id], [location_id], [tool_id], [loan_id], [line_id], [actor_user_id], [inventory_movement_type], [signed_quantity], [procurement_line_id])
        VALUES (@item_id, @location_id, @tool_id, @loan_id, @line_id, @actor_user_id, @inventory_movement_type, @signed_quantity, @procurement_line_id);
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
