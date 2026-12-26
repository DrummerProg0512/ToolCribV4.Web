
CREATE PROCEDURE [dbo].[sp_LAYER_VALUE_ADJUSTMENT_Select]
    @adjustment_id BIGINT = NULL,
    @layer_id BIGINT = NULL,
    @actor_user_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @adjustment_id IS NOT NULL
    BEGIN
        SELECT [adjustment_id], [layer_id], [actor_user_id], [amount_delta], [recorded_at_utc], [reason]
        FROM [dbo].[LAYER_VALUE_ADJUSTMENT]
        WHERE [adjustment_id] = @adjustment_id;
        RETURN;
    END;
    SELECT [adjustment_id], [layer_id], [actor_user_id], [amount_delta], [recorded_at_utc], [reason]
    FROM [dbo].[LAYER_VALUE_ADJUSTMENT]
    WHERE (@layer_id IS NULL OR [layer_id] = @layer_id)
      AND (@actor_user_id IS NULL OR [actor_user_id] = @actor_user_id)
    ORDER BY [adjustment_id];
END;
