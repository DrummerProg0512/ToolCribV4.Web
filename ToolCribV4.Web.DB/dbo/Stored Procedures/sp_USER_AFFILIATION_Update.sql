
CREATE PROCEDURE [dbo].[sp_USER_AFFILIATION_Update]
    @affiliation_id BIGINT,
    @user_id BIGINT,
    @org_unit_id BIGINT,
    @effective_from DATE,
    @effective_to DATE,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @affiliation_id IS NULL OR @affiliation_id <= 0
    BEGIN
        RAISERROR(N'affiliation_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @user_id IS NULL OR @user_id <= 0
    BEGIN
        RAISERROR(N'user_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @org_unit_id IS NULL OR @org_unit_id <= 0
    BEGIN
        RAISERROR(N'org_unit_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @effective_from IS NULL
    BEGIN
        RAISERROR(N'effective_from is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @user_id)
            RAISERROR(N'user_id does not reference an existing USER row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[ORG_UNIT] WHERE [org_unit_id] = @org_unit_id)
            RAISERROR(N'org_unit_id does not reference an existing ORG_UNIT row.', 16, 1);
        UPDATE [dbo].[USER_AFFILIATION]
        SET [user_id] = @user_id,
            [org_unit_id] = @org_unit_id,
            [effective_from] = @effective_from,
            [effective_to] = @effective_to
        WHERE [affiliation_id] = @affiliation_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'USER_AFFILIATION row missing, conflicting, or protected from this update.', 16, 1);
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
