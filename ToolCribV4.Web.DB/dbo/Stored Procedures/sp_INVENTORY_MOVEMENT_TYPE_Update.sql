
CREATE PROCEDURE [dbo].[sp_INVENTORY_MOVEMENT_TYPE_Update]
    @inventory_movement_type_id BIGINT,
    @description VARCHAR(200),
    @is_active BIT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @inventory_movement_type_id IS NULL OR @inventory_movement_type_id <= 0
    BEGIN
        RAISERROR(N'inventory_movement_type_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @description IS NULL
    BEGIN
        RAISERROR(N'description is required.', 16, 1);
        RETURN -1;
    END;
    IF @is_active IS NULL
    BEGIN
        RAISERROR(N'is_active is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        UPDATE [dbo].[INVENTORY_MOVEMENT_TYPE]
        SET [description] = @description,
            [is_active] = @is_active
        WHERE [inventory_movement_type_id] = @inventory_movement_type_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'INVENTORY_MOVEMENT_TYPE row not found.', 16, 1);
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
