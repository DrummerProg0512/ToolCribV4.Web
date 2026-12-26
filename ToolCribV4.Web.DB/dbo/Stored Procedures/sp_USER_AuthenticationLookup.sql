
CREATE PROCEDURE [dbo].[sp_USER_AuthenticationLookup]
    @LoginName NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    -- The USER.login_name collation is case-insensitive. A missing, blank,
    -- unknown, or inactive login returns the same empty result shape.
    SELECT
        [user_id],
        [password_hash]
    FROM [dbo].[USER]
    WHERE [login_name] = @LoginName
      AND [is_active] = 1;
END;
