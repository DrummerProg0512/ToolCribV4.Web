
CREATE PROCEDURE [dbo].[sp_VENDOR_Select]
    @vendor_id BIGINT = NULL,
    @name VARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @vendor_id IS NOT NULL
    BEGIN
        SELECT [vendor_id], [name]
        FROM [dbo].[VENDOR]
        WHERE [vendor_id] = @vendor_id;
        RETURN;
    END;
    SELECT [vendor_id], [name]
    FROM [dbo].[VENDOR]
    WHERE (@name IS NULL OR [name] = @name)
    ORDER BY [vendor_id];
END;
