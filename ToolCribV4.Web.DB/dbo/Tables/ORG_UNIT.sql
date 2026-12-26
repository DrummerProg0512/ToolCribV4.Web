CREATE TABLE [dbo].[ORG_UNIT] (
    [org_unit_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [name]        VARCHAR (200) NOT NULL,
    [kind]        VARCHAR (30)  NOT NULL,
    CONSTRAINT [PK_ORG_UNIT] PRIMARY KEY CLUSTERED ([org_unit_id] ASC)
);

