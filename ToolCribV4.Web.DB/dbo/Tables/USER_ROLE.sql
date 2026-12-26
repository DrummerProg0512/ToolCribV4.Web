CREATE TABLE [dbo].[USER_ROLE] (
    [user_id] BIGINT NOT NULL,
    [role_id] BIGINT NOT NULL,
    CONSTRAINT [PK_USER_ROLE] PRIMARY KEY CLUSTERED ([user_id] ASC, [role_id] ASC),
    CONSTRAINT [FK_USER_ROLE_role_id] FOREIGN KEY ([role_id]) REFERENCES [dbo].[APPLICATION_ROLE] ([role_id]),
    CONSTRAINT [FK_USER_ROLE_user_id] FOREIGN KEY ([user_id]) REFERENCES [dbo].[USER] ([user_id])
);

