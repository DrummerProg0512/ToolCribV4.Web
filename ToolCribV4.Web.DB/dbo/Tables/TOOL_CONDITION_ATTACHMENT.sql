CREATE TABLE [dbo].[TOOL_CONDITION_ATTACHMENT] (
    [tool_condition_attachment_id] BIGINT       IDENTITY (1, 1) NOT NULL,
    [history_id]                   BIGINT       NOT NULL,
    [file_id]                      BIGINT       NOT NULL,
    [attachment_kind]              VARCHAR (30) NOT NULL,
    CONSTRAINT [PK_TOOL_CONDITION_ATTACHMENT] PRIMARY KEY CLUSTERED ([tool_condition_attachment_id] ASC),
    CONSTRAINT [FK_TOOL_CONDITION_ATTACHMENT_file_id] FOREIGN KEY ([file_id]) REFERENCES [dbo].[FILE_METADATA] ([file_id]),
    CONSTRAINT [FK_TOOL_CONDITION_ATTACHMENT_history_id] FOREIGN KEY ([history_id]) REFERENCES [dbo].[TOOL_CONDITION_HISTORY] ([history_id]),
    CONSTRAINT [UQ_TOOL_CONDITION_ATTACHMENT_1] UNIQUE NONCLUSTERED ([history_id] ASC, [file_id] ASC)
);

