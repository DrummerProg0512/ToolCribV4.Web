
CREATE PROCEDURE [dbo].[sp_REQUEST_STATUS_HISTORY_Select]
    @history_id BIGINT = NULL,
    @request_id BIGINT = NULL,
    @new_status VARCHAR(30) = NULL,
    @changed_by_user_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @history_id IS NOT NULL
    BEGIN
        SELECT [history_id], [request_id], [previous_status], [new_status], [changed_by_user_id], [changed_at_utc], [reason], [status_version]
        FROM [dbo].[REQUEST_STATUS_HISTORY]
        WHERE [history_id] = @history_id;
        RETURN;
    END;
    SELECT [history_id], [request_id], [previous_status], [new_status], [changed_by_user_id], [changed_at_utc], [reason], [status_version]
    FROM [dbo].[REQUEST_STATUS_HISTORY]
    WHERE (@request_id IS NULL OR [request_id] = @request_id)
      AND (@new_status IS NULL OR [new_status] = @new_status)
      AND (@changed_by_user_id IS NULL OR [changed_by_user_id] = @changed_by_user_id)
    ORDER BY [history_id];
END;
