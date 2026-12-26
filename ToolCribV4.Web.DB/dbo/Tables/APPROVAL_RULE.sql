CREATE TABLE [dbo].[APPROVAL_RULE] (
    [rule_id]        BIGINT       IDENTITY (1, 1) NOT NULL,
    [policy_id]      BIGINT       NOT NULL,
    [min_cents]      BIGINT       NOT NULL,
    [max_cents]      BIGINT       NULL,
    [approver_role]  VARCHAR (30) NOT NULL,
    [effective_from] DATE         NOT NULL,
    [effective_to]   DATE         NULL,
    CONSTRAINT [PK_APPROVAL_RULE] PRIMARY KEY CLUSTERED ([rule_id] ASC),
    CONSTRAINT [CK_APPROVAL_RULE_1] CHECK ([effective_to] IS NULL OR [effective_to]>=[effective_from]),
    CONSTRAINT [CK_APPROVAL_RULE_2] CHECK ([min_cents]>=(0) AND ([max_cents] IS NULL OR [max_cents]>=[min_cents])),
    CONSTRAINT [FK_APPROVAL_RULE_policy_id] FOREIGN KEY ([policy_id]) REFERENCES [dbo].[APPROVAL_POLICY] ([policy_id])
);

