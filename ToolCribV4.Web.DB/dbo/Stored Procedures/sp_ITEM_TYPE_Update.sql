
CREATE PROCEDURE [dbo].[sp_ITEM_TYPE_Update]
    @type_id BIGINT,
    @name VARCHAR(200),
    @tracking_kind VARCHAR(30),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @type_id IS NULL OR @type_id <= 0
    BEGIN
        RAISERROR(N'type_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @name IS NULL
    BEGIN
        RAISERROR(N'name is required.', 16, 1);
        RETURN -1;
    END;
    IF @tracking_kind IS NULL
    BEGIN
        RAISERROR(N'tracking_kind is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        UPDATE [dbo].[ITEM_TYPE]
        SET [name] = @name,
            [tracking_kind] = @tracking_kind
        WHERE [type_id] = @type_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'ITEM_TYPE row not found.', 16, 1);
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
