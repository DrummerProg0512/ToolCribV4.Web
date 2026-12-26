
CREATE PROCEDURE [dbo].[sp_MATERIAL_REQUEST_LINE_Insert]
    @material_request_id BIGINT,
    @item_id BIGINT,
    @requested_quantity DECIMAL(19,4),
    @currency CHAR(3),
    @quoted_unit_cost DECIMAL(19,4) = NULL,
    @quoted_cost_at_utc DATETIME2(7) = NULL,
    @line_note VARCHAR(500) = NULL,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @material_request_id IS NULL
    BEGIN
        RAISERROR(N'material_request_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @item_id IS NULL
    BEGIN
        RAISERROR(N'item_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @requested_quantity IS NULL
    BEGIN
        RAISERROR(N'requested_quantity is required.', 16, 1);
        RETURN -1;
    END;
    IF @currency IS NULL
    BEGIN
        RAISERROR(N'currency is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[MATERIAL_REQUEST] WHERE [material_request_id] = @material_request_id)
            RAISERROR(N'material_request_id does not reference an existing MATERIAL_REQUEST row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATALOG_ITEM] WHERE [item_id] = @item_id)
            RAISERROR(N'item_id does not reference an existing CATALOG_ITEM row.', 16, 1);
        INSERT INTO [dbo].[MATERIAL_REQUEST_LINE]
        ([material_request_id], [item_id], [requested_quantity], [currency], [quoted_unit_cost], [quoted_cost_at_utc], [line_note])
        VALUES (@material_request_id, @item_id, @requested_quantity, @currency, @quoted_unit_cost, @quoted_cost_at_utc, @line_note);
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
