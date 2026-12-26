
CREATE PROCEDURE [dbo].[sp_VENDOR_CONTACT_POINT_Update]
    @contact_point_id BIGINT,
    @vendor_id BIGINT,
    @contact_type VARCHAR(20),
    @contact_value VARCHAR(320),
    @phone_extension VARCHAR(10),
    @label VARCHAR(100),
    @is_primary BIT,
    @is_active BIT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @contact_point_id IS NULL OR @contact_point_id <= 0
    BEGIN
        RAISERROR(N'contact_point_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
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
        UPDATE [dbo].[VENDOR_CONTACT_POINT]
        SET [vendor_id] = @vendor_id,
            [contact_type] = @contact_type,
            [contact_value] = @contact_value,
            [phone_extension] = @phone_extension,
            [label] = @label,
            [is_primary] = @is_primary,
            [is_active] = @is_active
        WHERE [contact_point_id] = @contact_point_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'VENDOR_CONTACT_POINT row missing, conflicting, or protected from this update.', 16, 1);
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
