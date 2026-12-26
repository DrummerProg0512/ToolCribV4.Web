
CREATE PROCEDURE [dbo].[sp_USER_AFFILIATION_Select]
    @affiliation_id BIGINT = NULL,
    @user_id BIGINT = NULL,
    @org_unit_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @affiliation_id IS NOT NULL
    BEGIN
        SELECT [affiliation_id], [user_id], [org_unit_id], [effective_from], [effective_to]
        FROM [dbo].[USER_AFFILIATION]
        WHERE [affiliation_id] = @affiliation_id;
        RETURN;
    END;
    SELECT [affiliation_id], [user_id], [org_unit_id], [effective_from], [effective_to]
    FROM [dbo].[USER_AFFILIATION]
    WHERE (@user_id IS NULL OR [user_id] = @user_id)
      AND (@org_unit_id IS NULL OR [org_unit_id] = @org_unit_id)
    ORDER BY [affiliation_id];
END;
