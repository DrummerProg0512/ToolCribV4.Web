
CREATE PROCEDURE [dbo].[sp_REQUEST_LINE_Select]
    @line_id BIGINT = NULL,
    @request_id BIGINT = NULL,
    @item_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @line_id IS NOT NULL
    BEGIN
        SELECT [line_id], [request_id], [item_id], [quantity], [submitted_unit_cost], [currency], [submitted_line_total], [delivered_quantity]
        FROM [dbo].[REQUEST_LINE]
        WHERE [line_id] = @line_id;
        RETURN;
    END;
    SELECT [line_id], [request_id], [item_id], [quantity], [submitted_unit_cost], [currency], [submitted_line_total], [delivered_quantity]
    FROM [dbo].[REQUEST_LINE]
    WHERE (@request_id IS NULL OR [request_id] = @request_id)
      AND (@item_id IS NULL OR [item_id] = @item_id)
    ORDER BY [line_id];
END;
