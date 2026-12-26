
CREATE PROCEDURE [dbo].[sp_BRAND_Select]
    @brand_id BIGINT = NULL,
    @name VARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @brand_id IS NOT NULL
    BEGIN
        SELECT [brand_id], [name]
        FROM [dbo].[BRAND]
        WHERE [brand_id] = @brand_id;
        RETURN;
    END;
    SELECT [brand_id], [name]
    FROM [dbo].[BRAND]
    WHERE (@name IS NULL OR [name] = @name)
    ORDER BY [brand_id];
END;
