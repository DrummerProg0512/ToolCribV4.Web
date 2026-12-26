
CREATE PROCEDURE [dbo].[sp_APPROVAL_POLICY_Update]
    @policy_id BIGINT,
    @name VARCHAR(200),
    @effective_from DATE,
    @effective_to DATE,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @policy_id IS NULL OR @policy_id <= 0
    BEGIN
        RAISERROR(N'policy_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @name IS NULL
    BEGIN
        RAISERROR(N'name is required.', 16, 1);
        RETURN -1;
    END;
    IF @effective_from IS NULL
    BEGIN
        RAISERROR(N'effective_from is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        UPDATE [dbo].[APPROVAL_POLICY]
        SET [name] = @name,
            [effective_from] = @effective_from,
            [effective_to] = @effective_to
        WHERE [policy_id] = @policy_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'APPROVAL_POLICY row not found.', 16, 1);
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
