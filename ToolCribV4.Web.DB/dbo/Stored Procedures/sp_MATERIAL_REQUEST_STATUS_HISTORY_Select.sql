
CREATE PROCEDURE [dbo].[sp_MATERIAL_REQUEST_STATUS_HISTORY_Select]
    @history_id BIGINT = NULL,
    @material_request_id BIGINT = NULL,
    @new_status_id SMALLINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @history_id IS NOT NULL
    BEGIN
        SELECT [history_id], [material_request_id], [previous_status_id], [new_status_id], [changed_by_user_id], [changed_at_utc], [status_version], [reason]
        FROM [dbo].[MATERIAL_REQUEST_STATUS_HISTORY]
        WHERE [history_id] = @history_id;
        RETURN;
    END;
    SELECT [history_id], [material_request_id], [previous_status_id], [new_status_id], [changed_by_user_id], [changed_at_utc], [status_version], [reason]
    FROM [dbo].[MATERIAL_REQUEST_STATUS_HISTORY]
    WHERE (@material_request_id IS NULL OR [material_request_id] = @material_request_id)
      AND (@new_status_id IS NULL OR [new_status_id] = @new_status_id)
    ORDER BY [history_id];
END;
