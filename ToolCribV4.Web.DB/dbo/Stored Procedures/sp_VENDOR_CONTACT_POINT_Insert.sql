
CREATE PROCEDURE [dbo].[sp_VENDOR_CONTACT_POINT_Insert]
    @vendor_id BIGINT,
    @contact_type VARCHAR(20),
    @contact_value VARCHAR(320),
    @phone_extension VARCHAR(10) = NULL,
    @label VARCHAR(100) = NULL,
    @is_primary BIT,
    @is_active BIT,
    @NewID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewID = NULL;
    IF @vendor_id IS NULL OR @vendor_id <= 0
    BEGIN
        RAISERROR(N'vendor_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @contact_type IS NULL
    BEGIN
        RAISERROR(N'contact_type is required.', 16, 1);
        RETURN -1;
    END;
    IF @contact_value IS NULL
    BEGIN
        RAISERROR(N'contact_value is required.', 16, 1);
        RETURN -1;
    END;
    IF @is_primary IS NULL
    BEGIN
        RAISERROR(N'is_primary is required.', 16, 1);
        RETURN -1;
    END;
    IF @is_active IS NULL
    BEGIN
        RAISERROR(N'is_active is required.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[VENDOR] WHERE [vendor_id] = @vendor_id)
            RAISERROR(N'vendor_id does not reference an existing VENDOR row.', 16, 1);
        INSERT INTO [dbo].[VENDOR_CONTACT_POINT]
        ([vendor_id], [contact_type], [contact_value], [phone_extension], [label], [is_primary], [is_active])
        VALUES (@vendor_id, @contact_type, @contact_value, @phone_extension, @label, @is_primary, @is_active);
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
