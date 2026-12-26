
CREATE PROCEDURE [dbo].[sp_CATALOG_ITEM_Update]
    @item_id BIGINT,
    @category_id BIGINT,
    @type_id BIGINT,
    @brand_id BIGINT,
    @description VARCHAR(500),
    @unit_of_measure VARCHAR(30),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @item_id IS NULL OR @item_id <= 0
    BEGIN
        RAISERROR(N'item_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @category_id IS NULL
    BEGIN
        RAISERROR(N'category_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @type_id IS NULL
    BEGIN
        RAISERROR(N'type_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @brand_id IS NULL
    BEGIN
        RAISERROR(N'brand_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @description IS NULL
    BEGIN
        RAISERROR(N'description is required.', 16, 1);
        RETURN -1;
    END;
    IF @unit_of_measure IS NULL
    BEGIN
        RAISERROR(N'unit_of_measure is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[CATEGORY] WHERE [category_id] = @category_id)
            RAISERROR(N'category_id does not reference an existing CATEGORY row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[ITEM_TYPE] WHERE [type_id] = @type_id)
            RAISERROR(N'type_id does not reference an existing ITEM_TYPE row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[BRAND] WHERE [brand_id] = @brand_id)
            RAISERROR(N'brand_id does not reference an existing BRAND row.', 16, 1);
        UPDATE [dbo].[CATALOG_ITEM]
        SET [category_id] = @category_id,
            [type_id] = @type_id,
            [brand_id] = @brand_id,
            [description] = @description,
            [unit_of_measure] = @unit_of_measure
        WHERE [item_id] = @item_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'CATALOG_ITEM row not found.', 16, 1);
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
