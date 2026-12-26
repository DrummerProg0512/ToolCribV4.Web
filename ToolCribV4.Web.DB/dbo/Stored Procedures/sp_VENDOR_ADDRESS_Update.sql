
CREATE PROCEDURE [dbo].[sp_VENDOR_ADDRESS_Update]
    @address_id BIGINT,
    @vendor_id BIGINT,
    @address_type VARCHAR(30),
    @address_line1 VARCHAR(200),
    @address_line2 VARCHAR(200),
    @locality VARCHAR(100),
    @administrative_area VARCHAR(100),
    @postal_code VARCHAR(30),
    @country_code CHAR(2),
    @is_primary BIT,
    @is_active BIT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @address_id IS NULL OR @address_id <= 0
    BEGIN
        RAISERROR(N'address_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @vendor_id IS NULL OR @vendor_id <= 0
    BEGIN
        RAISERROR(N'vendor_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @address_type IS NULL
    BEGIN
        RAISERROR(N'address_type is required.', 16, 1);
        RETURN -1;
    END;
    IF @address_line1 IS NULL
    BEGIN
        RAISERROR(N'address_line1 is required.', 16, 1);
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
        UPDATE [dbo].[VENDOR_ADDRESS]
        SET [vendor_id] = @vendor_id,
            [address_type] = @address_type,
            [address_line1] = @address_line1,
            [address_line2] = @address_line2,
            [locality] = @locality,
            [administrative_area] = @administrative_area,
            [postal_code] = @postal_code,
            [country_code] = @country_code,
            [is_primary] = @is_primary,
            [is_active] = @is_active
        WHERE [address_id] = @address_id;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'VENDOR_ADDRESS row missing, conflicting, or protected from this update.', 16, 1);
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
