
CREATE PROCEDURE [dbo].[sp_MOVEMENT_COST_ALLOCATION_Select]
    @allocation_id BIGINT = NULL,
    @movement_id BIGINT = NULL,
    @layer_id BIGINT = NULL,
    @reverses_allocation_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @allocation_id IS NOT NULL
    BEGIN
        SELECT [allocation_id], [movement_id], [layer_id], [reverses_allocation_id], [signed_quantity]
        FROM [dbo].[MOVEMENT_COST_ALLOCATION]
        WHERE [allocation_id] = @allocation_id;
        RETURN;
    END;
    SELECT [allocation_id], [movement_id], [layer_id], [reverses_allocation_id], [signed_quantity]
    FROM [dbo].[MOVEMENT_COST_ALLOCATION]
    WHERE (@movement_id IS NULL OR [movement_id] = @movement_id)
      AND (@layer_id IS NULL OR [layer_id] = @layer_id)
      AND (@reverses_allocation_id IS NULL OR [reverses_allocation_id] = @reverses_allocation_id)
    ORDER BY [allocation_id];
END;
