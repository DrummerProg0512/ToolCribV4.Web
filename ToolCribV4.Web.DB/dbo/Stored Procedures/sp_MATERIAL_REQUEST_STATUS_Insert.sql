
CREATE PROCEDURE [dbo].[sp_MATERIAL_REQUEST_STATUS_Insert]
    @status_id SMALLINT,
    @name VARCHAR(50),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @status_id IS NULL
    BEGIN
        RAISERROR(N'status_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @name IS NULL
    BEGIN
        RAISERROR(N'name is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        INSERT INTO [dbo].[MATERIAL_REQUEST_STATUS]
        ([status_id], [name])
        VALUES (@status_id, @name);
        SET @NewID = CONVERT(BIGINT, @status_id);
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
