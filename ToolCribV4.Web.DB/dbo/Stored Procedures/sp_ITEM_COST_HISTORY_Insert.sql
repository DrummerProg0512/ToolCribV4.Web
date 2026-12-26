
CREATE PROCEDURE [dbo].[sp_ITEM_COST_HISTORY_Insert]
    @item_id BIGINT,
    @unit_cost DECIMAL(19,2),
    @currency CHAR(3),
    @effective_from DATE,
    @revision BIGINT,
    @changed_by_user_id BIGINT,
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
    IF @unit_cost IS NULL
    BEGIN
        RAISERROR(N'unit_cost is required.', 16, 1);
        RETURN -1;
    END;
    IF @currency IS NULL
    BEGIN
        RAISERROR(N'currency is required.', 16, 1);
        RETURN -1;
    END;
    IF @effective_from IS NULL
    BEGIN
        RAISERROR(N'effective_from is required.', 16, 1);
        RETURN -1;
    END;
    IF @revision IS NULL
    BEGIN
        RAISERROR(N'revision is required.', 16, 1);
        RETURN -1;
    END;
    IF @changed_by_user_id IS NULL
    BEGIN
        RAISERROR(N'changed_by_user_id is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATALOG_ITEM] WHERE [item_id] = @item_id)
            RAISERROR(N'item_id does not reference an existing CATALOG_ITEM row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @changed_by_user_id)
            RAISERROR(N'changed_by_user_id does not reference an existing USER row.', 16, 1);
        INSERT INTO [dbo].[ITEM_COST_HISTORY]
        ([item_id], [unit_cost], [currency], [effective_from], [revision], [changed_by_user_id])
        VALUES (@item_id, @unit_cost, @currency, @effective_from, @revision, @changed_by_user_id);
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
