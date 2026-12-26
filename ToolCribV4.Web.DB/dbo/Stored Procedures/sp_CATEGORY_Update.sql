
CREATE PROCEDURE [dbo].[sp_CATEGORY_Update]
    @category_id BIGINT,
    @name VARCHAR(200),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @category_id IS NULL OR @category_id <= 0
    BEGIN
        RAISERROR(N'category_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @name IS NULL
    BEGIN
        RAISERROR(N'name is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        UPDATE [dbo].[CATEGORY]
        SET [name] = @name
        WHERE [category_id] = @category_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'CATEGORY row not found.', 16, 1);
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
