
CREATE PROCEDURE [dbo].[sp_CATEGORY_Select]
    @category_id BIGINT = NULL,
    @name VARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @category_id IS NOT NULL
    BEGIN
        SELECT [category_id], [name]
        FROM [dbo].[CATEGORY]
        WHERE [category_id] = @category_id;
        RETURN;
    END;
    SELECT [category_id], [name]
    FROM [dbo].[CATEGORY]
    WHERE (@name IS NULL OR [name] = @name)
    ORDER BY [category_id];
END;
