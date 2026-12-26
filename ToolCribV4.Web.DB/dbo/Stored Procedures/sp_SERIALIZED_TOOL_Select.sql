
CREATE PROCEDURE [dbo].[sp_SERIALIZED_TOOL_Select]
    @tool_id BIGINT = NULL,
    @item_id BIGINT = NULL,
    @location_id BIGINT = NULL,
    @status VARCHAR(30) = NULL,
    @current_condition VARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @tool_id IS NOT NULL
    BEGIN
        SELECT [tool_id], [item_id], [location_id], [serial_number], [status], [current_condition], [condition_version], [acquisition_layer_id]
        FROM [dbo].[SERIALIZED_TOOL]
        WHERE [tool_id] = @tool_id;
        RETURN;
    END;
    SELECT [tool_id], [item_id], [location_id], [serial_number], [status], [current_condition], [condition_version], [acquisition_layer_id]
    FROM [dbo].[SERIALIZED_TOOL]
    WHERE (@item_id IS NULL OR [item_id] = @item_id)
      AND (@location_id IS NULL OR [location_id] = @location_id)
      AND (@status IS NULL OR [status] = @status)
      AND (@current_condition IS NULL OR [current_condition] = @current_condition)
    ORDER BY [tool_id];
END;
