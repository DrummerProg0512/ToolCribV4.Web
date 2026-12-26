CREATE TABLE [dbo].[TOOL_CONDITION_HISTORY] (
    [history_id]         BIGINT        IDENTITY (1, 1) NOT NULL,
    [tool_id]            BIGINT        NOT NULL,
    [previous_condition] VARCHAR (200) NULL,
    [new_condition]      VARCHAR (200) NOT NULL,
    [changed_by_user_id] BIGINT        NOT NULL,
    [changed_at_utc]     DATETIME2 (7) DEFAULT (sysutcdatetime()) NOT NULL,
    [loan_id]            BIGINT        NULL,
    [reason]             VARCHAR (500) NULL,
    [condition_version]  BIGINT        NOT NULL,
    CONSTRAINT [PK_TOOL_CONDITION_HISTORY] PRIMARY KEY CLUSTERED ([history_id] ASC),
    CONSTRAINT [CK_TOOL_CONDITION_HISTORY_1] CHECK ([condition_version]>=(0)),
    CONSTRAINT [CK_TOOL_CONDITION_HISTORY_2] CHECK ([condition_version]=(0) AND [previous_condition] IS NULL OR [condition_version]>(0) AND [previous_condition] IS NOT NULL AND (([previous_condition]) collate Latin1_General_100_BIN2<>([new_condition]) collate Latin1_General_100_BIN2 OR datalength([previous_condition])<>datalength([new_condition]))),
    CONSTRAINT [FK_CONDITION_HISTORY_loan_tool] FOREIGN KEY ([loan_id], [tool_id]) REFERENCES [dbo].[TOOL_LOAN] ([loan_id], [tool_id]),
    CONSTRAINT [FK_TOOL_CONDITION_HISTORY_changed_by_user_id] FOREIGN KEY ([changed_by_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_TOOL_CONDITION_HISTORY_loan_id] FOREIGN KEY ([loan_id]) REFERENCES [dbo].[TOOL_LOAN] ([loan_id]),
    CONSTRAINT [FK_TOOL_CONDITION_HISTORY_tool_id] FOREIGN KEY ([tool_id]) REFERENCES [dbo].[SERIALIZED_TOOL] ([tool_id]),
    CONSTRAINT [UQ_TOOL_CONDITION_HISTORY_1] UNIQUE NONCLUSTERED ([tool_id] ASC, [condition_version] ASC)
);


GO
CREATE TRIGGER [dbo].[TR_TOOL_CONDITION_HISTORY_immutable] ON [dbo].[TOOL_CONDITION_HISTORY] INSTEAD OF UPDATE, DELETE AS
BEGIN
    SET NOCOUNT ON;
    THROW 51003, 'This table is append-only; corrections require new records.', 1;
END;
