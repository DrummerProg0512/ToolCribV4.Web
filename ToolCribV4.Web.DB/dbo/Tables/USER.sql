CREATE TABLE [dbo].[USER] (
    [user_id]       BIGINT         IDENTITY (1, 1) NOT NULL,
    [first_name]    NVARCHAR (100) NOT NULL,
    [last_name]     NVARCHAR (100) NOT NULL,
    [login_name]    NVARCHAR (100) COLLATE Latin1_General_100_CI_AS NOT NULL,
    [email]         NVARCHAR (320) COLLATE Latin1_General_100_CI_AS NOT NULL,
    [password_hash] VARCHAR (255)  NOT NULL,
    [is_active]     BIT            NOT NULL,
    CONSTRAINT [PK_USER] PRIMARY KEY CLUSTERED ([user_id] ASC),
    CONSTRAINT [CK_USER_1] CHECK (len(ltrim(rtrim([first_name])))>(0)),
    CONSTRAINT [CK_USER_2] CHECK (len(ltrim(rtrim([last_name])))>(0)),
    CONSTRAINT [CK_USER_3] CHECK (len(ltrim(rtrim([login_name])))>(0)),
    CONSTRAINT [CK_USER_4] CHECK (len(ltrim(rtrim([email])))>(0)),
    CONSTRAINT [CK_USER_5] CHECK (len([password_hash])>(0)),
    CONSTRAINT [UQ_USER_1] UNIQUE NONCLUSTERED ([login_name] ASC),
    CONSTRAINT [UQ_USER_2] UNIQUE NONCLUSTERED ([email] ASC)
);

