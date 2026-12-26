
CREATE PROCEDURE [dbo].[sp_USER_Select]
    @UserID BIGINT = NULL,
    @LoginName NVARCHAR(100) = NULL,
    @Email NVARCHAR(320) = NULL,
    @IsActive BIT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NULLIF(LTRIM(RTRIM(@LoginName)), N'') IS NULL SET @LoginName = NULL;
    IF NULLIF(LTRIM(RTRIM(@Email)), N'') IS NULL SET @Email = NULL;

    IF @UserID IS NOT NULL
    BEGIN
        SELECT
            [user_id],
            [first_name],
            [last_name],
            [login_name],
            [email],
            [is_active]
        FROM [dbo].[USER]
        WHERE [user_id] = @UserID;

        RETURN;
    END;

    SELECT
        [user_id],
        [first_name],
        [last_name],
        [login_name],
        [email],
        [is_active]
    FROM [dbo].[USER]
    WHERE (@LoginName IS NULL OR [login_name] = @LoginName)
      AND (@Email IS NULL OR [email] = @Email)
      AND (@IsActive IS NULL OR [is_active] = @IsActive)
    ORDER BY [user_id];
END;
