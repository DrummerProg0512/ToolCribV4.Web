
CREATE PROCEDURE [dbo].[sp_MATERIAL_REQUEST_LINE_Select]
    @material_request_line_id BIGINT = NULL,
    @material_request_id BIGINT = NULL,
    @item_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @material_request_line_id IS NOT NULL
    BEGIN
        SELECT [material_request_line_id], [material_request_id], [item_id], [requested_quantity], [currency], [quoted_unit_cost], [quoted_cost_at_utc], [line_note]
        FROM [dbo].[MATERIAL_REQUEST_LINE]
        WHERE [material_request_line_id] = @material_request_line_id;
        RETURN;
    END;
    SELECT [material_request_line_id], [material_request_id], [item_id], [requested_quantity], [currency], [quoted_unit_cost], [quoted_cost_at_utc], [line_note]
    FROM [dbo].[MATERIAL_REQUEST_LINE]
    WHERE (@material_request_id IS NULL OR [material_request_id] = @material_request_id)
      AND (@item_id IS NULL OR [item_id] = @item_id)
    ORDER BY [material_request_line_id];
END;
