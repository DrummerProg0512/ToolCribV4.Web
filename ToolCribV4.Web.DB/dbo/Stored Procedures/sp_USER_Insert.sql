
CREATE PROCEDURE [dbo].[sp_USER_Insert]
    @first_name NVARCHAR(100),
    @last_name NVARCHAR(100),
    @login_name NVARCHAR(100),
    @email NVARCHAR(320),
    @password_hash VARCHAR(255),
    @is_active BIT,
    @NewUserID BIGINT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @NewUserID = NULL;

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
        INSERT INTO [dbo].[USER]
        (
            [first_name],
            [last_name],
            [login_name],
            [email],
            [password_hash],
            [is_active]
        )
        VALUES
        (
            @first_name,
            @last_name,
            @login_name,
            @email,
            @password_hash,
            @is_active
        );

        SET @NewUserID = CONVERT(BIGINT, SCOPE_IDENTITY());
        RETURN 0;
    END TRY
    BEGIN CATCH
        SET @NewUserID = NULL;

        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();

        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
