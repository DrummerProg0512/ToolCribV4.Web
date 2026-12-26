
CREATE PROCEDURE [dbo].[sp_TOOL_LOAN_Insert]
    @tool_id BIGINT,
    @borrower_user_id BIGINT,
    @issue_condition VARCHAR(200),
    @returned_at DATETIME2(7) = NULL,
    @return_condition VARCHAR(200) = NULL,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @tool_id IS NULL OR @tool_id <= 0
    BEGIN
        RAISERROR(N'tool_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @borrower_user_id IS NULL OR @borrower_user_id <= 0
    BEGIN
        RAISERROR(N'borrower_user_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @issue_condition IS NULL
    BEGIN
        RAISERROR(N'issue_condition is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[SERIALIZED_TOOL] WHERE [tool_id] = @tool_id)
            RAISERROR(N'tool_id does not reference an existing SERIALIZED_TOOL row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @borrower_user_id)
            RAISERROR(N'borrower_user_id does not reference an existing USER row.', 16, 1);
        INSERT INTO [dbo].[TOOL_LOAN]
        ([tool_id], [borrower_user_id], [issue_condition], [returned_at], [return_condition])
        VALUES (@tool_id, @borrower_user_id, @issue_condition, @returned_at, @return_condition);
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
