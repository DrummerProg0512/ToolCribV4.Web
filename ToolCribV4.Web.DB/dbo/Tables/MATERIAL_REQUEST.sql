CREATE TABLE [dbo].[MATERIAL_REQUEST] (
    [material_request_id]  BIGINT        IDENTITY (1, 1) NOT NULL,
    [vendor_id]            BIGINT        NOT NULL,
    [created_by_user_id]   BIGINT        NOT NULL,
    [current_status_id]    SMALLINT      NOT NULL,
    [purchase_request_ref] VARCHAR (100) NULL,
    [created_at_utc]       DATETIME2 (7) DEFAULT (sysutcdatetime()) NOT NULL,
    [status_version]       BIGINT        NOT NULL,
    [purchase_order_ref]   VARCHAR (100) NULL,
    CONSTRAINT [PK_MATERIAL_REQUEST] PRIMARY KEY CLUSTERED ([material_request_id] ASC),
    CONSTRAINT [CK_MATERIAL_REQUEST_1] CHECK ([status_version]>=(0)),
    CONSTRAINT [FK_MATERIAL_REQUEST_created_by_user_id] FOREIGN KEY ([created_by_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_MATERIAL_REQUEST_current_status_id] FOREIGN KEY ([current_status_id]) REFERENCES [dbo].[MATERIAL_REQUEST_STATUS] ([status_id]),
    CONSTRAINT [FK_MATERIAL_REQUEST_vendor_id] FOREIGN KEY ([vendor_id]) REFERENCES [dbo].[VENDOR] ([vendor_id])
);


GO
CREATE NONCLUSTERED INDEX [IX_MATERIAL_REQUEST_status_time]
    ON [dbo].[MATERIAL_REQUEST]([current_status_id] ASC, [created_at_utc] ASC);


GO
CREATE TRIGGER [dbo].[TR_MATERIAL_REQUEST_history] ON [dbo].[MATERIAL_REQUEST] AFTER INSERT, UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted i LEFT JOIN deleted d ON d.[material_request_id] = i.[material_request_id]
        WHERE (d.[material_request_id] IS NULL AND i.[status_version] <> 0)
           OR (d.[material_request_id] IS NOT NULL AND i.[current_status_id] <> d.[current_status_id] AND i.[status_version] <> d.[status_version] + 1)
           OR (d.[material_request_id] IS NOT NULL AND NOT (i.[current_status_id] <> d.[current_status_id]) AND i.[status_version] <> d.[status_version]))
        THROW 51000, 'Invalid initial or changed snapshot version.', 1;
    IF EXISTS (SELECT 1 FROM inserted i LEFT JOIN deleted d ON d.[material_request_id] = i.[material_request_id] WHERE d.[material_request_id] IS NULL OR i.[current_status_id] <> d.[current_status_id])
    BEGIN
        DECLARE @actor BIGINT = TRY_CONVERT(BIGINT, SESSION_CONTEXT(N'actor_user_id'));
        IF @actor IS NULL OR NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @actor AND [is_active] = 1)
            THROW 51001, 'An active actor_user_id session context is required.', 1;
        DECLARE @reason VARCHAR(8000) = TRY_CONVERT(VARCHAR(8000), SESSION_CONTEXT(N'change_reason'));
        IF SESSION_CONTEXT(N'change_reason') IS NOT NULL AND (@reason IS NULL OR DATALENGTH(@reason) > 500)
            THROW 51006, 'Change reason must fit in 500 bytes.', 1;
        INSERT INTO [dbo].[MATERIAL_REQUEST_STATUS_HISTORY] ([material_request_id], [previous_status_id], [new_status_id], [changed_by_user_id], [changed_at_utc], [reason], [status_version])
        SELECT i.[material_request_id], d.[current_status_id], i.[current_status_id], @actor, SYSUTCDATETIME(), @reason, i.[status_version] FROM inserted i LEFT JOIN deleted d ON d.[material_request_id] = i.[material_request_id]
        WHERE d.[material_request_id] IS NULL OR i.[current_status_id] <> d.[current_status_id];
    END;
END;
