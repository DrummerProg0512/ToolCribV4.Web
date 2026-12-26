
CREATE PROCEDURE [dbo].[sp_MATERIAL_REQUEST_STATUS_Select]
    @status_id SMALLINT = NULL,
    @name VARCHAR(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @status_id IS NOT NULL
    BEGIN
        SELECT [status_id], [name]
        FROM [dbo].[MATERIAL_REQUEST_STATUS]
        WHERE [status_id] = @status_id;
        RETURN;
    END;
    SELECT [status_id], [name]
    FROM [dbo].[MATERIAL_REQUEST_STATUS]
    WHERE (@name IS NULL OR [name] = @name)
    ORDER BY [status_id];
END;
