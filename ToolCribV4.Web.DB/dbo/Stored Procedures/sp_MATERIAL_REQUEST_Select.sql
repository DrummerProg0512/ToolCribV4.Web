
CREATE PROCEDURE [dbo].[sp_MATERIAL_REQUEST_Select]
    @material_request_id BIGINT = NULL,
    @vendor_id BIGINT = NULL,
    @current_status_id SMALLINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @material_request_id IS NOT NULL
    BEGIN
        SELECT [material_request_id], [vendor_id], [created_by_user_id], [current_status_id], [purchase_request_ref], [created_at_utc], [status_version], [purchase_order_ref]
        FROM [dbo].[MATERIAL_REQUEST]
        WHERE [material_request_id] = @material_request_id;
        RETURN;
    END;
    SELECT [material_request_id], [vendor_id], [created_by_user_id], [current_status_id], [purchase_request_ref], [created_at_utc], [status_version], [purchase_order_ref]
    FROM [dbo].[MATERIAL_REQUEST]
    WHERE (@vendor_id IS NULL OR [vendor_id] = @vendor_id)
      AND (@current_status_id IS NULL OR [current_status_id] = @current_status_id)
    ORDER BY [material_request_id];
END;
