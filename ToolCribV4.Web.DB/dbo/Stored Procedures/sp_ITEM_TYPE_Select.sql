
CREATE PROCEDURE [dbo].[sp_ITEM_TYPE_Select]
    @type_id BIGINT = NULL,
    @name VARCHAR(200) = NULL,
    @tracking_kind VARCHAR(30) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @type_id IS NOT NULL
    BEGIN
        SELECT [type_id], [name], [tracking_kind]
        FROM [dbo].[ITEM_TYPE]
        WHERE [type_id] = @type_id;
        RETURN;
    END;
    SELECT [type_id], [name], [tracking_kind]
    FROM [dbo].[ITEM_TYPE]
    WHERE (@name IS NULL OR [name] = @name)
      AND (@tracking_kind IS NULL OR [tracking_kind] = @tracking_kind)
    ORDER BY [type_id];
END;
