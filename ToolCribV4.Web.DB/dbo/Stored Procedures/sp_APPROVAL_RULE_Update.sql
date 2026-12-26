
CREATE PROCEDURE [dbo].[sp_APPROVAL_RULE_Update]
    @rule_id BIGINT,
    @policy_id BIGINT,
    @min_cents BIGINT,
    @max_cents BIGINT,
    @approver_role VARCHAR(30),
    @effective_from DATE,
    @effective_to DATE,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @rule_id IS NULL OR @rule_id <= 0
    BEGIN
        RAISERROR(N'rule_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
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
        UPDATE [dbo].[APPROVAL_RULE]
        SET [policy_id] = @policy_id,
            [min_cents] = @min_cents,
            [max_cents] = @max_cents,
            [approver_role] = @approver_role,
            [effective_from] = @effective_from,
            [effective_to] = @effective_to
        WHERE [rule_id] = @rule_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'APPROVAL_RULE row not found.', 16, 1);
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
