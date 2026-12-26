
CREATE PROCEDURE [dbo].[sp_MATERIAL_REQUEST_LINE_Update]
    @material_request_line_id BIGINT,
    @material_request_id BIGINT,
    @item_id BIGINT,
    @requested_quantity DECIMAL(19,4),
    @currency CHAR(3),
    @quoted_unit_cost DECIMAL(19,4),
    @quoted_cost_at_utc DATETIME2(7),
    @line_note VARCHAR(500),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @material_request_line_id IS NULL OR @material_request_line_id <= 0
    BEGIN
        RAISERROR(N'material_request_line_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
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
        UPDATE [dbo].[MATERIAL_REQUEST_LINE]
        SET [material_request_id] = @material_request_id,
            [item_id] = @item_id,
            [requested_quantity] = @requested_quantity,
            [currency] = @currency,
            [quoted_unit_cost] = @quoted_unit_cost,
            [quoted_cost_at_utc] = @quoted_cost_at_utc,
            [line_note] = @line_note
        WHERE [material_request_line_id] = @material_request_line_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'MATERIAL_REQUEST_LINE row not found.', 16, 1);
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
