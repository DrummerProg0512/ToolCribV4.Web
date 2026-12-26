CREATE TABLE [dbo].[MATERIAL_REQUEST_STATUS_HISTORY] (
    [history_id]          BIGINT        IDENTITY (1, 1) NOT NULL,
    [material_request_id] BIGINT        NOT NULL,
    [previous_status_id]  SMALLINT      NULL,
    [new_status_id]       SMALLINT      NOT NULL,
    [changed_by_user_id]  BIGINT        NOT NULL,
    [changed_at_utc]      DATETIME2 (7) DEFAULT (sysutcdatetime()) NOT NULL,
    [status_version]      BIGINT        NOT NULL,
    [reason]              VARCHAR (500) NULL,
    CONSTRAINT [PK_MATERIAL_REQUEST_STATUS_HISTORY] PRIMARY KEY CLUSTERED ([history_id] ASC),
    CONSTRAINT [CK_MATERIAL_REQUEST_STATUS_HISTORY_1] CHECK ([status_version]>=(0)),
    CONSTRAINT [CK_MATERIAL_REQUEST_STATUS_HISTORY_2] CHECK ([status_version]=(0) AND [previous_status_id] IS NULL OR [status_version]>(0) AND [previous_status_id] IS NOT NULL AND [previous_status_id]<>[new_status_id]),
    CONSTRAINT [FK_MATERIAL_REQUEST_STATUS_HISTORY_changed_by_user_id] FOREIGN KEY ([changed_by_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_MATERIAL_REQUEST_STATUS_HISTORY_material_request_id] FOREIGN KEY ([material_request_id]) REFERENCES [dbo].[MATERIAL_REQUEST] ([material_request_id]),
    CONSTRAINT [FK_MATERIAL_REQUEST_STATUS_HISTORY_new_status_id] FOREIGN KEY ([new_status_id]) REFERENCES [dbo].[MATERIAL_REQUEST_STATUS] ([status_id]),
    CONSTRAINT [FK_MATERIAL_REQUEST_STATUS_HISTORY_previous_status_id] FOREIGN KEY ([previous_status_id]) REFERENCES [dbo].[MATERIAL_REQUEST_STATUS] ([status_id]),
    CONSTRAINT [UQ_MATERIAL_REQUEST_STATUS_HISTORY_1] UNIQUE NONCLUSTERED ([material_request_id] ASC, [status_version] ASC)
);


GO
CREATE TRIGGER [dbo].[TR_MATERIAL_REQUEST_STATUS_HISTORY_immutable] ON [dbo].[MATERIAL_REQUEST_STATUS_HISTORY] INSTEAD OF UPDATE, DELETE AS
BEGIN
    SET NOCOUNT ON;
    THROW 51003, 'This table is append-only; corrections require new records.', 1;
END;
