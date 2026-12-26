CREATE TABLE [dbo].[TOOL_LOAN] (
    [loan_id]          BIGINT        IDENTITY (1, 1) NOT NULL,
    [tool_id]          BIGINT        NOT NULL,
    [borrower_user_id] BIGINT        NOT NULL,
    [issued_at]        DATETIME2 (7) DEFAULT (sysutcdatetime()) NOT NULL,
    [issue_condition]  VARCHAR (200) NOT NULL,
    [returned_at]      DATETIME2 (7) NULL,
    [return_condition] VARCHAR (200) NULL,
    CONSTRAINT [PK_TOOL_LOAN] PRIMARY KEY CLUSTERED ([loan_id] ASC),
    CONSTRAINT [FK_TOOL_LOAN_borrower_user_id] FOREIGN KEY ([borrower_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_TOOL_LOAN_tool_id] FOREIGN KEY ([tool_id]) REFERENCES [dbo].[SERIALIZED_TOOL] ([tool_id]),
    CONSTRAINT [UQ_TOOL_LOAN_1] UNIQUE NONCLUSTERED ([loan_id] ASC, [tool_id] ASC)
);


GO
CREATE UNIQUE NONCLUSTERED INDEX [UX_TOOL_LOAN_open_tool]
    ON [dbo].[TOOL_LOAN]([tool_id] ASC) WHERE ([returned_at] IS NULL);

