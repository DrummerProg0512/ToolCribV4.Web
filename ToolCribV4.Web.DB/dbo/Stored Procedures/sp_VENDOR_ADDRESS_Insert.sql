
CREATE PROCEDURE [dbo].[sp_VENDOR_ADDRESS_Insert]
    @vendor_id BIGINT,
    @address_type VARCHAR(30),
    @address_line1 VARCHAR(200),
    @address_line2 VARCHAR(200) = NULL,
    @locality VARCHAR(100) = NULL,
    @administrative_area VARCHAR(100) = NULL,
    @postal_code VARCHAR(30) = NULL,
    @country_code CHAR(2) = NULL,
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
        INSERT INTO [dbo].[VENDOR_ADDRESS]
        ([vendor_id], [address_type], [address_line1], [address_line2], [locality], [administrative_area], [postal_code], [country_code], [is_primary], [is_active])
        VALUES (@vendor_id, @address_type, @address_line1, @address_line2, @locality, @administrative_area, @postal_code, @country_code, @is_primary, @is_active);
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
