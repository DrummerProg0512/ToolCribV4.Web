
CREATE PROCEDURE [dbo].[sp_REQUEST_Select]
    @request_id BIGINT = NULL,
    @requester_user_id BIGINT = NULL,
    @org_unit_id BIGINT = NULL,
    @current_status VARCHAR(30) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @request_id IS NOT NULL
    BEGIN
        SELECT [request_id], [requester_user_id], [org_unit_id], [current_status], [submitted_at], [status_version]
        FROM [dbo].[REQUEST]
        WHERE [request_id] = @request_id;
        RETURN;
    END;
    SELECT [request_id], [requester_user_id], [org_unit_id], [current_status], [submitted_at], [status_version]
    FROM [dbo].[REQUEST]
    WHERE (@requester_user_id IS NULL OR [requester_user_id] = @requester_user_id)
      AND (@org_unit_id IS NULL OR [org_unit_id] = @org_unit_id)
      AND (@current_status IS NULL OR [current_status] = @current_status)
    ORDER BY [request_id];
END;
