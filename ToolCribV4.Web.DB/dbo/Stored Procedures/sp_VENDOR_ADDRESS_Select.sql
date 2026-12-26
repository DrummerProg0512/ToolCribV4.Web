
CREATE PROCEDURE [dbo].[sp_VENDOR_ADDRESS_Select]
    @address_id BIGINT = NULL,
    @vendor_id BIGINT = NULL,
    @address_type VARCHAR(30) = NULL,
    @is_primary BIT = NULL,
    @is_active BIT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @address_id IS NOT NULL
    BEGIN
        SELECT [address_id], [vendor_id], [address_type], [address_line1], [address_line2], [locality], [administrative_area], [postal_code], [country_code], [is_primary], [is_active]
        FROM [dbo].[VENDOR_ADDRESS]
        WHERE [address_id] = @address_id;
        RETURN;
    END;
    SELECT [address_id], [vendor_id], [address_type], [address_line1], [address_line2], [locality], [administrative_area], [postal_code], [country_code], [is_primary], [is_active]
    FROM [dbo].[VENDOR_ADDRESS]
    WHERE (@vendor_id IS NULL OR [vendor_id] = @vendor_id)
      AND (@address_type IS NULL OR [address_type] = @address_type)
      AND (@is_primary IS NULL OR [is_primary] = @is_primary)
      AND (@is_active IS NULL OR [is_active] = @is_active)
    ORDER BY [address_id];
END;
