CREATE TABLE [dbo].[APPROVAL_DELEGATION] (
    [delegation_id]     BIGINT IDENTITY (1, 1) NOT NULL,
    [delegator_user_id] BIGINT NOT NULL,
    [delegate_user_id]  BIGINT NOT NULL,
    [effective_from]    DATE   NOT NULL,
    [effective_to]      DATE   NULL,
    CONSTRAINT [PK_APPROVAL_DELEGATION] PRIMARY KEY CLUSTERED ([delegation_id] ASC),
    CONSTRAINT [CK_APPROVAL_DELEGATION_1] CHECK ([effective_to] IS NULL OR [effective_to]>=[effective_from]),
    CONSTRAINT [CK_APPROVAL_DELEGATION_2] CHECK ([delegator_user_id]<>[delegate_user_id]),
    CONSTRAINT [FK_APPROVAL_DELEGATION_delegate_user_id] FOREIGN KEY ([delegate_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_APPROVAL_DELEGATION_delegator_user_id] FOREIGN KEY ([delegator_user_id]) REFERENCES [dbo].[USER] ([user_id])
);

