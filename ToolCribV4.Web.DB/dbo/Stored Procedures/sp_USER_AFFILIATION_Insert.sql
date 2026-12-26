
CREATE PROCEDURE [dbo].[sp_USER_AFFILIATION_Insert]
    @user_id BIGINT,
    @org_unit_id BIGINT,
    @effective_from DATE,
    @effective_to DATE = NULL,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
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
        INSERT INTO [dbo].[USER_AFFILIATION]
        ([user_id], [org_unit_id], [effective_from], [effective_to])
        VALUES (@user_id, @org_unit_id, @effective_from, @effective_to);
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
