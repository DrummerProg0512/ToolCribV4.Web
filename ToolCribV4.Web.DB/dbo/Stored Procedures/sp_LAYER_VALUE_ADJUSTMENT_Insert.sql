
CREATE PROCEDURE [dbo].[sp_LAYER_VALUE_ADJUSTMENT_Insert]
    @layer_id BIGINT,
    @actor_user_id BIGINT,
    @amount_delta DECIMAL(19,4),
    @reason VARCHAR(500),
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @layer_id IS NULL
    BEGIN
        RAISERROR(N'layer_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @actor_user_id IS NULL
    BEGIN
        RAISERROR(N'actor_user_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @amount_delta IS NULL
    BEGIN
        RAISERROR(N'amount_delta is required.', 16, 1);
        RETURN -1;
    END;
    IF @reason IS NULL
    BEGIN
        RAISERROR(N'reason is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[ACQUISITION_LAYER] WHERE [layer_id] = @layer_id)
            RAISERROR(N'layer_id does not reference an existing ACQUISITION_LAYER row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @actor_user_id)
            RAISERROR(N'actor_user_id does not reference an existing USER row.', 16, 1);
        INSERT INTO [dbo].[LAYER_VALUE_ADJUSTMENT]
        ([layer_id], [actor_user_id], [amount_delta], [reason])
        VALUES (@layer_id, @actor_user_id, @amount_delta, @reason);
        SET @NewID = CONVERT(BIGINT, SCOPE_IDENTITY());
        RETURN 0;
    END TRY
    BEGIN CATCH
        SET @NewID = NULL;
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
