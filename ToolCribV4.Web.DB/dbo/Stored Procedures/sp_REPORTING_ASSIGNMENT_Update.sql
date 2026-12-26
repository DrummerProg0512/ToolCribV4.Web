
CREATE PROCEDURE [dbo].[sp_REPORTING_ASSIGNMENT_Update]
    @assignment_id BIGINT,
    @subject_user_id BIGINT,
    @approver_user_id BIGINT,
    @org_unit_id BIGINT,
    @role VARCHAR(30),
    @effective_from DATE,
    @effective_to DATE,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @assignment_id IS NULL OR @assignment_id <= 0
    BEGIN
        RAISERROR(N'assignment_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @subject_user_id IS NULL OR @subject_user_id <= 0
    BEGIN
        RAISERROR(N'subject_user_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @approver_user_id IS NULL OR @approver_user_id <= 0
    BEGIN
        RAISERROR(N'approver_user_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @org_unit_id IS NOT NULL AND @org_unit_id <= 0
    BEGIN
        RAISERROR(N'org_unit_id must be positive when supplied.', 16, 1);
        RETURN -1;
    END;
    IF @role IS NULL
    BEGIN
        RAISERROR(N'role is required.', 16, 1);
        RETURN -1;
    END;
    IF @effective_from IS NULL
    BEGIN
        RAISERROR(N'effective_from is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @subject_user_id)
            RAISERROR(N'subject_user_id does not reference an existing USER row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @approver_user_id)
            RAISERROR(N'approver_user_id does not reference an existing USER row.', 16, 1);
        IF @org_unit_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM [dbo].[ORG_UNIT] WHERE [org_unit_id] = @org_unit_id)
            RAISERROR(N'org_unit_id does not reference an existing ORG_UNIT row.', 16, 1);
        UPDATE [dbo].[REPORTING_ASSIGNMENT]
        SET [subject_user_id] = @subject_user_id,
            [approver_user_id] = @approver_user_id,
            [org_unit_id] = @org_unit_id,
            [role] = @role,
            [effective_from] = @effective_from,
            [effective_to] = @effective_to
        WHERE [assignment_id] = @assignment_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'REPORTING_ASSIGNMENT row missing, conflicting, or protected from this update.', 16, 1);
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
