
CREATE PROCEDURE [dbo].[sp_INVENTORY_MOVEMENT_TYPE_Insert]
    @code VARCHAR(30),
    @description VARCHAR(200),
    @is_active BIT,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @code IS NULL
    BEGIN
        RAISERROR(N'code is required.', 16, 1);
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
        INSERT INTO [dbo].[INVENTORY_MOVEMENT_TYPE]
        ([code], [description], [is_active])
        VALUES (@code, @description, @is_active);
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
