
CREATE PROCEDURE [dbo].[sp_CATALOG_ITEM_Insert]
    @category_id BIGINT,
    @type_id BIGINT,
    @brand_id BIGINT,
    @description VARCHAR(500),
    @unit_of_measure VARCHAR(30),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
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
        INSERT INTO [dbo].[CATALOG_ITEM]
        ([category_id], [type_id], [brand_id], [description], [unit_of_measure])
        VALUES (@category_id, @type_id, @brand_id, @description, @unit_of_measure);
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
