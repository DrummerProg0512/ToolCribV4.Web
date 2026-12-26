
CREATE PROCEDURE [dbo].[sp_APPLICATION_ROLE_Select]
    @role_id BIGINT = NULL,
    @role_name NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @role_id IS NOT NULL
    BEGIN
        SELECT [role_id], [role_name], [description]
        FROM [dbo].[APPLICATION_ROLE]
        WHERE [role_id] = @role_id;
        RETURN;
    END;
    SELECT [role_id], [role_name], [description]
    FROM [dbo].[APPLICATION_ROLE]
    WHERE (@role_name IS NULL OR [role_name] = @role_name)
    ORDER BY [role_id];
END;
