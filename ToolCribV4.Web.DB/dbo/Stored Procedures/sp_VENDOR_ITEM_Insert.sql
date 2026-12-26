
CREATE PROCEDURE [dbo].[sp_VENDOR_ITEM_Insert]
    @vendor_id BIGINT,
    @item_id BIGINT,
    @vendor_sku VARCHAR(100),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @vendor_id IS NULL OR @vendor_id <= 0
    BEGIN
        RAISERROR(N'vendor_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @item_id IS NULL OR @item_id <= 0
    BEGIN
        RAISERROR(N'item_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @vendor_sku IS NULL
    BEGIN
        RAISERROR(N'vendor_sku is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[VENDOR] WHERE [vendor_id] = @vendor_id)
            RAISERROR(N'vendor_id does not reference an existing VENDOR row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATALOG_ITEM] WHERE [item_id] = @item_id)
            RAISERROR(N'item_id does not reference an existing CATALOG_ITEM row.', 16, 1);
        INSERT INTO [dbo].[VENDOR_ITEM]
        ([vendor_id], [item_id], [vendor_sku])
        VALUES (@vendor_id, @item_id, @vendor_sku);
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
