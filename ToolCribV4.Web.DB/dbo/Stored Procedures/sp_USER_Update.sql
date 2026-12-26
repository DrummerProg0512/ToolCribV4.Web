
CREATE PROCEDURE [dbo].[sp_USER_Update]
    @UserID BIGINT,
    @first_name NVARCHAR(100),
    @last_name NVARCHAR(100),
    @login_name NVARCHAR(100),
    @email NVARCHAR(320),
    @password_hash VARCHAR(255),
    @is_active BIT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;

    IF @UserID IS NULL OR @UserID <= 0
    BEGIN
        RAISERROR(N'UserID is required and must be greater than 0.', 16, 1);
        RETURN -1;
    END;

    IF NULLIF(LTRIM(RTRIM(@first_name)), N'') IS NULL
    BEGIN
        RAISERROR(N'first_name is required and cannot be blank.', 16, 1);
        RETURN -1;
    END;

    IF NULLIF(LTRIM(RTRIM(@last_name)), N'') IS NULL
    BEGIN
        RAISERROR(N'last_name is required and cannot be blank.', 16, 1);
        RETURN -1;
    END;

    IF NULLIF(LTRIM(RTRIM(@login_name)), N'') IS NULL
    BEGIN
        RAISERROR(N'login_name is required and cannot be blank.', 16, 1);
        RETURN -1;
    END;

    IF NULLIF(LTRIM(RTRIM(@email)), N'') IS NULL
    BEGIN
        RAISERROR(N'email is required and cannot be blank.', 16, 1);
        RETURN -1;
    END;

    IF NULLIF(LTRIM(RTRIM(@password_hash)), '') IS NULL
    BEGIN
        RAISERROR(N'password_hash is required and cannot be blank.', 16, 1);
        RETURN -1;
    END;

    IF @is_active IS NULL
    BEGIN
        RAISERROR(N'is_active is required.', 16, 1);
        RETURN -1;
    END;

    BEGIN TRY
        UPDATE [dbo].[USER]
        SET
            [first_name] = @first_name,
            [last_name] = @last_name,
            [login_name] = @login_name,
            [email] = @email,
            [password_hash] = @password_hash,
            [is_active] = @is_active
        WHERE [user_id] = @UserID;

        SET @RowsAffected = @@ROWCOUNT;

        IF @RowsAffected = 0
        BEGIN
            RAISERROR(N'UserID was not found; no user was updated.', 16, 1);
        END;

        RETURN 0;
    END TRY
    BEGIN CATCH
        SET @RowsAffected = 0;

        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();

        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
