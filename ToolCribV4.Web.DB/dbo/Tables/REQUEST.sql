CREATE TABLE [dbo].[REQUEST] (
    [request_id]        BIGINT        IDENTITY (1, 1) NOT NULL,
    [requester_user_id] BIGINT        NOT NULL,
    [org_unit_id]       BIGINT        NOT NULL,
    [current_status]    VARCHAR (30)  NOT NULL,
    [submitted_at]      DATETIME2 (7) NULL,
    [status_version]    BIGINT        NOT NULL,
    CONSTRAINT [PK_REQUEST] PRIMARY KEY CLUSTERED ([request_id] ASC),
    CONSTRAINT [CK_REQUEST_1] CHECK ([status_version]>=(0)),
    CONSTRAINT [FK_REQUEST_current_status] FOREIGN KEY ([current_status]) REFERENCES [dbo].[REQUEST_STATUS] ([status_code]),
    CONSTRAINT [FK_REQUEST_org_unit_id] FOREIGN KEY ([org_unit_id]) REFERENCES [dbo].[ORG_UNIT] ([org_unit_id]),
    CONSTRAINT [FK_REQUEST_requester_user_id] FOREIGN KEY ([requester_user_id]) REFERENCES [dbo].[USER] ([user_id])
);


GO
CREATE TRIGGER [dbo].[TR_REQUEST_history] ON [dbo].[REQUEST] AFTER INSERT, UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted i LEFT JOIN deleted d ON d.[request_id] = i.[request_id]
        WHERE (d.[request_id] IS NULL AND i.[status_version] <> 0)
           OR (d.[request_id] IS NOT NULL AND (i.[current_status] COLLATE Latin1_General_100_BIN2 <> d.[current_status] COLLATE Latin1_General_100_BIN2 OR DATALENGTH(i.[current_status]) <> DATALENGTH(d.[current_status])) AND i.[status_version] <> d.[status_version] + 1)
           OR (d.[request_id] IS NOT NULL AND NOT ((i.[current_status] COLLATE Latin1_General_100_BIN2 <> d.[current_status] COLLATE Latin1_General_100_BIN2 OR DATALENGTH(i.[current_status]) <> DATALENGTH(d.[current_status]))) AND i.[status_version] <> d.[status_version]))
        THROW 51000, 'Invalid initial or changed snapshot version.', 1;
    IF EXISTS (SELECT 1 FROM inserted i LEFT JOIN deleted d ON d.[request_id] = i.[request_id] WHERE d.[request_id] IS NULL OR (i.[current_status] COLLATE Latin1_General_100_BIN2 <> d.[current_status] COLLATE Latin1_General_100_BIN2 OR DATALENGTH(i.[current_status]) <> DATALENGTH(d.[current_status])))
    BEGIN
        DECLARE @actor BIGINT = TRY_CONVERT(BIGINT, SESSION_CONTEXT(N'actor_user_id'));
        IF @actor IS NULL OR NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @actor AND [is_active] = 1)
            THROW 51001, 'An active actor_user_id session context is required.', 1;
        DECLARE @reason VARCHAR(8000) = TRY_CONVERT(VARCHAR(8000), SESSION_CONTEXT(N'change_reason'));
        IF SESSION_CONTEXT(N'change_reason') IS NOT NULL AND (@reason IS NULL OR DATALENGTH(@reason) > 500)
            THROW 51006, 'Change reason must fit in 500 bytes.', 1;
        INSERT INTO [dbo].[REQUEST_STATUS_HISTORY] ([request_id], [previous_status], [new_status], [changed_by_user_id], [changed_at_utc], [reason], [status_version])
        SELECT i.[request_id], d.[current_status], i.[current_status], @actor, SYSUTCDATETIME(), @reason, i.[status_version] FROM inserted i LEFT JOIN deleted d ON d.[request_id] = i.[request_id]
        WHERE d.[request_id] IS NULL OR (i.[current_status] COLLATE Latin1_General_100_BIN2 <> d.[current_status] COLLATE Latin1_General_100_BIN2 OR DATALENGTH(i.[current_status]) <> DATALENGTH(d.[current_status]));
    END;
END;
