
CREATE PROCEDURE [dbo].[sp_USER_ROLE_Select]
    @user_id BIGINT = NULL,
    @role_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT [user_id], [role_id]
    FROM [dbo].[USER_ROLE]
    WHERE (@user_id IS NULL OR [user_id] = @user_id)
      AND (@role_id IS NULL OR [role_id] = @role_id)
    ORDER BY [user_id], [role_id];
END;
