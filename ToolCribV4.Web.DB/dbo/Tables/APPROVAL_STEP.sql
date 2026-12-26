CREATE TABLE [dbo].[APPROVAL_STEP] (
    [approval_id]      BIGINT        IDENTITY (1, 1) NOT NULL,
    [request_id]       BIGINT        NOT NULL,
    [rule_id]          BIGINT        NOT NULL,
    [assigned_user_id] BIGINT        NOT NULL,
    [acted_by_user_id] BIGINT        NULL,
    [delegation_id]    BIGINT        NULL,
    [decision]         VARCHAR (30)  NULL,
    [decided_at]       DATETIME2 (7) NULL,
    CONSTRAINT [PK_APPROVAL_STEP] PRIMARY KEY CLUSTERED ([approval_id] ASC),
    CONSTRAINT [FK_APPROVAL_STEP_acted_by_user_id] FOREIGN KEY ([acted_by_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_APPROVAL_STEP_assigned_user_id] FOREIGN KEY ([assigned_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_APPROVAL_STEP_delegation_id] FOREIGN KEY ([delegation_id]) REFERENCES [dbo].[APPROVAL_DELEGATION] ([delegation_id]),
    CONSTRAINT [FK_APPROVAL_STEP_request_id] FOREIGN KEY ([request_id]) REFERENCES [dbo].[REQUEST] ([request_id]),
    CONSTRAINT [FK_APPROVAL_STEP_rule_id] FOREIGN KEY ([rule_id]) REFERENCES [dbo].[APPROVAL_RULE] ([rule_id]),
    CONSTRAINT [UQ_APPROVAL_STEP_1] UNIQUE NONCLUSTERED ([request_id] ASC)
);

