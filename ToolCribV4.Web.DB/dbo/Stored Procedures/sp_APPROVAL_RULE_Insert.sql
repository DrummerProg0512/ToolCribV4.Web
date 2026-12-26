
CREATE PROCEDURE [dbo].[sp_APPROVAL_RULE_Insert]
    @policy_id BIGINT,
    @min_cents BIGINT,
    @max_cents BIGINT = NULL,
    @approver_role VARCHAR(30),
    @effective_from DATE,
    @effective_to DATE = NULL,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @policy_id IS NULL
    BEGIN
        RAISERROR(N'policy_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @min_cents IS NULL
    BEGIN
        RAISERROR(N'min_cents is required.', 16, 1);
        RETURN -1;
    END;
    IF @approver_role IS NULL
    BEGIN
        RAISERROR(N'approver_role is required.', 16, 1);
        RETURN -1;
    END;
    IF @effective_from IS NULL
    BEGIN
        RAISERROR(N'effective_from is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[APPROVAL_POLICY] WHERE [policy_id] = @policy_id)
            RAISERROR(N'policy_id does not reference an existing APPROVAL_POLICY row.', 16, 1);
        INSERT INTO [dbo].[APPROVAL_RULE]
        ([policy_id], [min_cents], [max_cents], [approver_role], [effective_from], [effective_to])
        VALUES (@policy_id, @min_cents, @max_cents, @approver_role, @effective_from, @effective_to);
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
