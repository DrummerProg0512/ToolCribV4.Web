
CREATE PROCEDURE [dbo].[sp_CATEGORY_Insert]
    @name VARCHAR(200),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @name IS NULL
    BEGIN
        RAISERROR(N'name is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        INSERT INTO [dbo].[CATEGORY]
        ([name])
        VALUES (@name);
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
