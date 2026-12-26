
CREATE PROCEDURE [dbo].[sp_LOCATION_Select]
    @location_id BIGINT = NULL,
    @name VARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @location_id IS NOT NULL
    BEGIN
        SELECT [location_id], [name]
        FROM [dbo].[LOCATION]
        WHERE [location_id] = @location_id;
        RETURN;
    END;
    SELECT [location_id], [name]
    FROM [dbo].[LOCATION]
    WHERE (@name IS NULL OR [name] = @name)
    ORDER BY [location_id];
END;
