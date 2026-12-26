
CREATE PROCEDURE [dbo].[sp_LOW_STOCK_ALERT_Insert]
    @threshold_id BIGINT,
    @observed_quantity DECIMAL(19,4),
    @status VARCHAR(30),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @threshold_id IS NULL
    BEGIN
        RAISERROR(N'threshold_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @observed_quantity IS NULL
    BEGIN
        RAISERROR(N'observed_quantity is required.', 16, 1);
        RETURN -1;
    END;
    IF @status IS NULL
    BEGIN
        RAISERROR(N'status is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[STOCK_THRESHOLD] WHERE [threshold_id] = @threshold_id)
            RAISERROR(N'threshold_id does not reference an existing STOCK_THRESHOLD row.', 16, 1);
        INSERT INTO [dbo].[LOW_STOCK_ALERT]
        ([threshold_id], [observed_quantity], [status])
        VALUES (@threshold_id, @observed_quantity, @status);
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
