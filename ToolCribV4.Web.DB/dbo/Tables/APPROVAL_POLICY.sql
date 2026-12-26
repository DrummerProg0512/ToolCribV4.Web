CREATE TABLE [dbo].[APPROVAL_POLICY] (
    [policy_id]      BIGINT        IDENTITY (1, 1) NOT NULL,
    [name]           VARCHAR (200) NOT NULL,
    [effective_from] DATE          NOT NULL,
    [effective_to]   DATE          NULL,
    CONSTRAINT [PK_APPROVAL_POLICY] PRIMARY KEY CLUSTERED ([policy_id] ASC),
    CONSTRAINT [CK_APPROVAL_POLICY_1] CHECK ([effective_to] IS NULL OR [effective_to]>=[effective_from])
);

