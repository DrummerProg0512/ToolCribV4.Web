
CREATE PROCEDURE [dbo].[sp_LOW_STOCK_ALERT_Select]
    @alert_id BIGINT = NULL,
    @threshold_id BIGINT = NULL,
    @status VARCHAR(30) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @alert_id IS NOT NULL
    BEGIN
        SELECT [alert_id], [threshold_id], [observed_quantity], [occurred_at], [status]
        FROM [dbo].[LOW_STOCK_ALERT]
        WHERE [alert_id] = @alert_id;
        RETURN;
    END;
    SELECT [alert_id], [threshold_id], [observed_quantity], [occurred_at], [status]
    FROM [dbo].[LOW_STOCK_ALERT]
    WHERE (@threshold_id IS NULL OR [threshold_id] = @threshold_id)
      AND (@status IS NULL OR [status] = @status)
    ORDER BY [alert_id];
END;
