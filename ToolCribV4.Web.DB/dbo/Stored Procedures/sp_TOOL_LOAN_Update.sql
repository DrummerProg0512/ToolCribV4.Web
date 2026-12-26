
CREATE PROCEDURE [dbo].[sp_TOOL_LOAN_Update]
    @loan_id BIGINT,
    @returned_at DATETIME2(7),
    @return_condition VARCHAR(200),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @loan_id IS NULL OR @loan_id <= 0
    BEGIN
        RAISERROR(N'loan_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        UPDATE [dbo].[TOOL_LOAN]
        SET [returned_at] = @returned_at,
            [return_condition] = @return_condition
        WHERE [loan_id] = @loan_id AND [returned_at] IS NULL;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'TOOL_LOAN row missing, conflicting, or protected from this update.', 16, 1);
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
