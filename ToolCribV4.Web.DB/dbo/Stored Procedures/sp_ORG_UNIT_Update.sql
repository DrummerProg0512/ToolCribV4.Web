
CREATE PROCEDURE [dbo].[sp_ORG_UNIT_Update]
    @org_unit_id BIGINT,
    @name VARCHAR(200),
    @kind VARCHAR(30),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @org_unit_id IS NULL OR @org_unit_id <= 0
    BEGIN
        RAISERROR(N'org_unit_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @name IS NULL
    BEGIN
        RAISERROR(N'name is required.', 16, 1);
        RETURN -1;
    END;
    IF @kind IS NULL
    BEGIN
        RAISERROR(N'kind is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        UPDATE [dbo].[ORG_UNIT]
        SET [name] = @name,
            [kind] = @kind
        WHERE [org_unit_id] = @org_unit_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'ORG_UNIT row missing, conflicting, or protected from this update.', 16, 1);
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
