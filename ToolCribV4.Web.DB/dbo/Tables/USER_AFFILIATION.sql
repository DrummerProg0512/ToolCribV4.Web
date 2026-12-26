CREATE TABLE [dbo].[USER_AFFILIATION] (
    [affiliation_id] BIGINT IDENTITY (1, 1) NOT NULL,
    [user_id]        BIGINT NOT NULL,
    [org_unit_id]    BIGINT NOT NULL,
    [effective_from] DATE   NOT NULL,
    [effective_to]   DATE   NULL,
    CONSTRAINT [PK_USER_AFFILIATION] PRIMARY KEY CLUSTERED ([affiliation_id] ASC),
    CONSTRAINT [CK_USER_AFFILIATION_1] CHECK ([effective_to] IS NULL OR [effective_to]>=[effective_from]),
    CONSTRAINT [FK_USER_AFFILIATION_org_unit_id] FOREIGN KEY ([org_unit_id]) REFERENCES [dbo].[ORG_UNIT] ([org_unit_id]),
    CONSTRAINT [FK_USER_AFFILIATION_user_id] FOREIGN KEY ([user_id]) REFERENCES [dbo].[USER] ([user_id])
);

