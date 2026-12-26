
CREATE PROCEDURE [dbo].[sp_VENDOR_CONTACT_POINT_Select]
    @contact_point_id BIGINT = NULL,
    @vendor_id BIGINT = NULL,
    @contact_type VARCHAR(20) = NULL,
    @is_primary BIT = NULL,
    @is_active BIT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @contact_point_id IS NOT NULL
    BEGIN
        SELECT [contact_point_id], [vendor_id], [contact_type], [contact_value], [phone_extension], [label], [is_primary], [is_active]
        FROM [dbo].[VENDOR_CONTACT_POINT]
        WHERE [contact_point_id] = @contact_point_id;
        RETURN;
    END;
    SELECT [contact_point_id], [vendor_id], [contact_type], [contact_value], [phone_extension], [label], [is_primary], [is_active]
    FROM [dbo].[VENDOR_CONTACT_POINT]
    WHERE (@vendor_id IS NULL OR [vendor_id] = @vendor_id)
      AND (@contact_type IS NULL OR [contact_type] = @contact_type)
      AND (@is_primary IS NULL OR [is_primary] = @is_primary)
      AND (@is_active IS NULL OR [is_active] = @is_active)
    ORDER BY [contact_point_id];
END;
