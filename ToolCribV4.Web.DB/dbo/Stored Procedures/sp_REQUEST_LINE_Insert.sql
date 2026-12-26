
CREATE PROCEDURE [dbo].[sp_REQUEST_LINE_Insert]
    @request_id BIGINT,
    @item_id BIGINT,
    @quantity DECIMAL(19,4),
    @submitted_unit_cost DECIMAL(19,2) = NULL,
    @currency CHAR(3) = NULL,
    @submitted_line_total DECIMAL(19,2) = NULL,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @request_id IS NULL OR @request_id <= 0
    BEGIN
        RAISERROR(N'request_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @item_id IS NULL OR @item_id <= 0
    BEGIN
        RAISERROR(N'item_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @quantity IS NULL
    BEGIN
        RAISERROR(N'quantity is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[REQUEST] WHERE [request_id] = @request_id)
            RAISERROR(N'request_id does not reference an existing REQUEST row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATALOG_ITEM] WHERE [item_id] = @item_id)
            RAISERROR(N'item_id does not reference an existing CATALOG_ITEM row.', 16, 1);
        INSERT INTO [dbo].[REQUEST_LINE]
        ([request_id], [item_id], [quantity], [submitted_unit_cost], [currency], [submitted_line_total])
        SELECT @request_id, @item_id, @quantity, @submitted_unit_cost, @currency, @submitted_line_total
        FROM [dbo].[REQUEST] WITH (UPDLOCK, HOLDLOCK)
        WHERE [request_id] = @request_id AND [submitted_at] IS NULL;
        DECLARE @InsertedRows INT = @@ROWCOUNT;
        IF @InsertedRows <> 1
            RAISERROR(N'Request missing or already submitted; no line inserted.', 16, 1);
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
