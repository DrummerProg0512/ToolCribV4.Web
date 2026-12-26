
CREATE PROCEDURE [dbo].[sp_LOW_STOCK_ALERT_Update]
    @alert_id BIGINT,
    @threshold_id BIGINT,
    @observed_quantity DECIMAL(19,4),
    @status VARCHAR(30),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @alert_id IS NULL OR @alert_id <= 0
    BEGIN
        RAISERROR(N'alert_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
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
        UPDATE [dbo].[LOW_STOCK_ALERT]
        SET [threshold_id] = @threshold_id,
            [observed_quantity] = @observed_quantity,
            [status] = @status
        WHERE [alert_id] = @alert_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'LOW_STOCK_ALERT row not found.', 16, 1);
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
