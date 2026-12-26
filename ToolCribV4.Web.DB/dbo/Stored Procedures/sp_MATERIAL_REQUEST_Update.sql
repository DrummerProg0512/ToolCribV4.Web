
CREATE PROCEDURE [dbo].[sp_MATERIAL_REQUEST_Update]
    @material_request_id BIGINT,
    @vendor_id BIGINT,
    @current_status_id SMALLINT,
    @purchase_request_ref VARCHAR(100),
    @purchase_order_ref VARCHAR(100),
    @ExpectedVersion BIGINT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @material_request_id IS NULL OR @material_request_id <= 0
    BEGIN
        RAISERROR(N'material_request_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @vendor_id IS NULL
    BEGIN
        RAISERROR(N'vendor_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @current_status_id IS NULL
    BEGIN
        RAISERROR(N'current_status_id is required.', 16, 1);
        RETURN -1;
    END;
    IF @ExpectedVersion IS NULL OR @ExpectedVersion < 0
    BEGIN
        RAISERROR(N'ExpectedVersion must be nonnegative.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[VENDOR] WHERE [vendor_id] = @vendor_id)
            RAISERROR(N'vendor_id does not reference an existing VENDOR row.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM [dbo].[MATERIAL_REQUEST_STATUS] WHERE [status_id] = @current_status_id)
            RAISERROR(N'current_status_id does not reference an existing MATERIAL_REQUEST_STATUS row.', 16, 1);
        UPDATE [dbo].[MATERIAL_REQUEST]
        SET [vendor_id] = @vendor_id,
            [current_status_id] = @current_status_id,
            [purchase_request_ref] = @purchase_request_ref,
            [purchase_order_ref] = @purchase_order_ref,
            [status_version] = [status_version] + CASE WHEN [current_status_id] <> @current_status_id THEN 1 ELSE 0 END
        WHERE [material_request_id] = @material_request_id AND [status_version] = @ExpectedVersion;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'MATERIAL_REQUEST row not found or version conflict.', 16, 1);
        RETURN 0;
    END TRY
    BEGIN CATCH
        SET @RowsAffected = 0;
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
