
CREATE PROCEDURE [dbo].[sp_REQUEST_Insert]
    @requester_user_id BIGINT,
    @org_unit_id BIGINT,
    @current_status VARCHAR(30),
    @submitted_at DATETIME2(7) = NULL,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @requester_user_id IS NULL OR @requester_user_id <= 0
    BEGIN
        RAISERROR(N'requester_user_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @org_unit_id IS NULL OR @org_unit_id <= 0
    BEGIN
        RAISERROR(N'org_unit_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @current_status IS NULL
    BEGIN
        RAISERROR(N'current_status is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @requester_user_id)
            RAISERROR(N'requester_user_id does not reference an existing USER row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[ORG_UNIT] WHERE [org_unit_id] = @org_unit_id)
            RAISERROR(N'org_unit_id does not reference an existing ORG_UNIT row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[REQUEST_STATUS] WHERE [status_code] = @current_status)
            RAISERROR(N'current_status does not reference an existing REQUEST_STATUS row.', 16, 1);
        INSERT INTO [dbo].[REQUEST]
        ([requester_user_id], [org_unit_id], [current_status], [submitted_at], [status_version])
        VALUES (@requester_user_id, @org_unit_id, @current_status, @submitted_at, 0);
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
