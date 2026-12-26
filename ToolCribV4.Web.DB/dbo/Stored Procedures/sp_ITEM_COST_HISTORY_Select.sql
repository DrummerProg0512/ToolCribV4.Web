
CREATE PROCEDURE [dbo].[sp_ITEM_COST_HISTORY_Select]
    @cost_id BIGINT = NULL,
    @item_id BIGINT = NULL,
    @effective_from DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @cost_id IS NOT NULL
    BEGIN
        SELECT [cost_id], [item_id], [unit_cost], [currency], [effective_from], [revision], [changed_by_user_id], [recorded_at_utc]
        FROM [dbo].[ITEM_COST_HISTORY]
        WHERE [cost_id] = @cost_id;
        RETURN;
    END;
    SELECT [cost_id], [item_id], [unit_cost], [currency], [effective_from], [revision], [changed_by_user_id], [recorded_at_utc]
    FROM [dbo].[ITEM_COST_HISTORY]
    WHERE (@item_id IS NULL OR [item_id] = @item_id)
      AND (@effective_from IS NULL OR [effective_from] = @effective_from)
    ORDER BY [cost_id];
END;
