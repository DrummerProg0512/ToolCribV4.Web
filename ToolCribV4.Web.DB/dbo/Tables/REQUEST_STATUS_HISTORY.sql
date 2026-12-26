CREATE TABLE [dbo].[REQUEST_STATUS_HISTORY] (
    [history_id]         BIGINT        IDENTITY (1, 1) NOT NULL,
    [request_id]         BIGINT        NOT NULL,
    [previous_status]    VARCHAR (30)  NULL,
    [new_status]         VARCHAR (30)  NOT NULL,
    [changed_by_user_id] BIGINT        NOT NULL,
    [changed_at_utc]     DATETIME2 (7) DEFAULT (sysutcdatetime()) NOT NULL,
    [reason]             VARCHAR (500) NULL,
    [status_version]     BIGINT        NOT NULL,
    CONSTRAINT [PK_REQUEST_STATUS_HISTORY] PRIMARY KEY CLUSTERED ([history_id] ASC),
    CONSTRAINT [CK_REQUEST_STATUS_HISTORY_1] CHECK ([status_version]>=(0)),
    CONSTRAINT [CK_REQUEST_STATUS_HISTORY_2] CHECK ([status_version]=(0) AND [previous_status] IS NULL OR [status_version]>(0) AND [previous_status] IS NOT NULL AND (([previous_status]) collate Latin1_General_100_BIN2<>([new_status]) collate Latin1_General_100_BIN2 OR datalength([previous_status])<>datalength([new_status]))),
    CONSTRAINT [FK_REQUEST_STATUS_HISTORY_changed_by_user_id] FOREIGN KEY ([changed_by_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_REQUEST_STATUS_HISTORY_new_status] FOREIGN KEY ([new_status]) REFERENCES [dbo].[REQUEST_STATUS] ([status_code]),
    CONSTRAINT [FK_REQUEST_STATUS_HISTORY_previous_status] FOREIGN KEY ([previous_status]) REFERENCES [dbo].[REQUEST_STATUS] ([status_code]),
    CONSTRAINT [FK_REQUEST_STATUS_HISTORY_request_id] FOREIGN KEY ([request_id]) REFERENCES [dbo].[REQUEST] ([request_id]),
    CONSTRAINT [UQ_REQUEST_STATUS_HISTORY_1] UNIQUE NONCLUSTERED ([request_id] ASC, [status_version] ASC)
);


GO
CREATE TRIGGER [dbo].[TR_REQUEST_STATUS_HISTORY_immutable] ON [dbo].[REQUEST_STATUS_HISTORY] INSTEAD OF UPDATE, DELETE AS
BEGIN
    SET NOCOUNT ON;
    THROW 51003, 'This table is append-only; corrections require new records.', 1;
END;
