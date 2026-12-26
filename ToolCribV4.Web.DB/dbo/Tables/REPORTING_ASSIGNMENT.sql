CREATE TABLE [dbo].[REPORTING_ASSIGNMENT] (
    [assignment_id]    BIGINT       IDENTITY (1, 1) NOT NULL,
    [subject_user_id]  BIGINT       NOT NULL,
    [approver_user_id] BIGINT       NOT NULL,
    [org_unit_id]      BIGINT       NULL,
    [role]             VARCHAR (30) NOT NULL,
    [effective_from]   DATE         NOT NULL,
    [effective_to]     DATE         NULL,
    CONSTRAINT [PK_REPORTING_ASSIGNMENT] PRIMARY KEY CLUSTERED ([assignment_id] ASC),
    CONSTRAINT [CK_REPORTING_ASSIGNMENT_1] CHECK ([effective_to] IS NULL OR [effective_to]>=[effective_from]),
    CONSTRAINT [FK_REPORTING_ASSIGNMENT_approver_user_id] FOREIGN KEY ([approver_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_REPORTING_ASSIGNMENT_org_unit_id] FOREIGN KEY ([org_unit_id]) REFERENCES [dbo].[ORG_UNIT] ([org_unit_id]),
    CONSTRAINT [FK_REPORTING_ASSIGNMENT_subject_user_id] FOREIGN KEY ([subject_user_id]) REFERENCES [dbo].[USER] ([user_id])
);

