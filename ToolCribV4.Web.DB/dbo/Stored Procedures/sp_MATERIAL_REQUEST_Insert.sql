
CREATE PROCEDURE [dbo].[sp_MATERIAL_REQUEST_Insert]
    @vendor_id BIGINT,
    @created_by_user_id BIGINT,
    @current_status_id SMALLINT,
    @purchase_request_ref VARCHAR(100) = NULL,
    @purchase_order_ref VARCHAR(100) = NULL,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @vendor_id IS NULL
    BEGIN
        RAISERROR(N'vendor_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @created_by_user_id IS NULL
    BEGIN
        RAISERROR(N'created_by_user_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @current_status_id IS NULL
    BEGIN
        RAISERROR(N'current_status_id is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[VENDOR] WHERE [vendor_id] = @vendor_id)
            RAISERROR(N'vendor_id does not reference an existing VENDOR row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @created_by_user_id)
            RAISERROR(N'created_by_user_id does not reference an existing USER row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[MATERIAL_REQUEST_STATUS] WHERE [status_id] = @current_status_id)
            RAISERROR(N'current_status_id does not reference an existing MATERIAL_REQUEST_STATUS row.', 16, 1);
        INSERT INTO [dbo].[MATERIAL_REQUEST]
        ([vendor_id], [created_by_user_id], [current_status_id], [purchase_request_ref], [purchase_order_ref], [status_version])
        VALUES (@vendor_id, @created_by_user_id, @current_status_id, @purchase_request_ref, @purchase_order_ref, 0);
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
