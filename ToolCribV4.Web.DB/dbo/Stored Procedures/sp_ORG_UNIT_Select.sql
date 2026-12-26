
CREATE PROCEDURE [dbo].[sp_ORG_UNIT_Select]
    @org_unit_id BIGINT = NULL,
    @name VARCHAR(200) = NULL,
    @kind VARCHAR(30) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @org_unit_id IS NOT NULL
    BEGIN
        SELECT [org_unit_id], [name], [kind]
        FROM [dbo].[ORG_UNIT]
        WHERE [org_unit_id] = @org_unit_id;
        RETURN;
    END;
    SELECT [org_unit_id], [name], [kind]
    FROM [dbo].[ORG_UNIT]
    WHERE (@name IS NULL OR [name] = @name)
      AND (@kind IS NULL OR [kind] = @kind)
    ORDER BY [org_unit_id];
END;
