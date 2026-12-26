CREATE TABLE [dbo].[SERIALIZED_TOOL] (
    [tool_id]              BIGINT        IDENTITY (1, 1) NOT NULL,
    [item_id]              BIGINT        NOT NULL,
    [location_id]          BIGINT        NOT NULL,
    [serial_number]        VARCHAR (100) NOT NULL,
    [status]               VARCHAR (30)  NOT NULL,
    [current_condition]    VARCHAR (200) NOT NULL,
    [condition_version]    BIGINT        NOT NULL,
    [acquisition_layer_id] BIGINT        NOT NULL,
    CONSTRAINT [PK_SERIALIZED_TOOL] PRIMARY KEY CLUSTERED ([tool_id] ASC),
    CONSTRAINT [CK_SERIALIZED_TOOL_1] CHECK ([condition_version]>=(0)),
    CONSTRAINT [FK_SERIALIZED_TOOL_acquisition_layer_id] FOREIGN KEY ([acquisition_layer_id]) REFERENCES [dbo].[ACQUISITION_LAYER] ([layer_id]),
    CONSTRAINT [FK_SERIALIZED_TOOL_item_id] FOREIGN KEY ([item_id]) REFERENCES [dbo].[CATALOG_ITEM] ([item_id]),
    CONSTRAINT [FK_SERIALIZED_TOOL_layer_item] FOREIGN KEY ([acquisition_layer_id], [item_id]) REFERENCES [dbo].[ACQUISITION_LAYER] ([layer_id], [item_id]),
    CONSTRAINT [FK_SERIALIZED_TOOL_location_id] FOREIGN KEY ([location_id]) REFERENCES [dbo].[LOCATION] ([location_id]),
    CONSTRAINT [UQ_SERIALIZED_TOOL_1] UNIQUE NONCLUSTERED ([serial_number] ASC),
    CONSTRAINT [UQ_SERIALIZED_TOOL_2] UNIQUE NONCLUSTERED ([tool_id] ASC, [item_id] ASC)
);


GO
CREATE TRIGGER [dbo].[TR_SERIALIZED_TOOL_history] ON [dbo].[SERIALIZED_TOOL] AFTER INSERT, UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted i LEFT JOIN deleted d ON d.[tool_id] = i.[tool_id]
        WHERE (d.[tool_id] IS NULL AND i.[condition_version] <> 0)
           OR (d.[tool_id] IS NOT NULL AND (i.[current_condition] COLLATE Latin1_General_100_BIN2 <> d.[current_condition] COLLATE Latin1_General_100_BIN2 OR DATALENGTH(i.[current_condition]) <> DATALENGTH(d.[current_condition])) AND i.[condition_version] <> d.[condition_version] + 1)
           OR (d.[tool_id] IS NOT NULL AND NOT ((i.[current_condition] COLLATE Latin1_General_100_BIN2 <> d.[current_condition] COLLATE Latin1_General_100_BIN2 OR DATALENGTH(i.[current_condition]) <> DATALENGTH(d.[current_condition]))) AND i.[condition_version] <> d.[condition_version]))
        THROW 51000, 'Invalid initial or changed snapshot version.', 1;
    IF EXISTS (SELECT 1 FROM inserted i LEFT JOIN deleted d ON d.[tool_id] = i.[tool_id] WHERE d.[tool_id] IS NULL OR (i.[current_condition] COLLATE Latin1_General_100_BIN2 <> d.[current_condition] COLLATE Latin1_General_100_BIN2 OR DATALENGTH(i.[current_condition]) <> DATALENGTH(d.[current_condition])))
    BEGIN
        DECLARE @actor BIGINT = TRY_CONVERT(BIGINT, SESSION_CONTEXT(N'actor_user_id'));
        IF @actor IS NULL OR NOT EXISTS (SELECT 1 FROM [dbo].[USER] WHERE [user_id] = @actor AND [is_active] = 1)
            THROW 51001, 'An active actor_user_id session context is required.', 1;
        DECLARE @reason VARCHAR(8000) = TRY_CONVERT(VARCHAR(8000), SESSION_CONTEXT(N'change_reason'));
        IF SESSION_CONTEXT(N'change_reason') IS NOT NULL AND (@reason IS NULL OR DATALENGTH(@reason) > 500)
            THROW 51006, 'Change reason must fit in 500 bytes.', 1;
        DECLARE @loan BIGINT = TRY_CONVERT(BIGINT, SESSION_CONTEXT(N'tool_condition_loan_id'));
        IF SESSION_CONTEXT(N'tool_condition_loan_id') IS NOT NULL AND @loan IS NULL
            THROW 51002, 'Invalid tool_condition_loan_id session context.', 1;
        INSERT INTO [dbo].[TOOL_CONDITION_HISTORY] ([tool_id], [previous_condition], [new_condition], [changed_by_user_id], [changed_at_utc], [reason], [condition_version], [loan_id])
        SELECT i.[tool_id], d.[current_condition], i.[current_condition], @actor, SYSUTCDATETIME(), @reason, i.[condition_version], CASE WHEN d.[tool_id] IS NULL THEN NULL ELSE @loan END FROM inserted i LEFT JOIN deleted d ON d.[tool_id] = i.[tool_id]
        WHERE d.[tool_id] IS NULL OR (i.[current_condition] COLLATE Latin1_General_100_BIN2 <> d.[current_condition] COLLATE Latin1_General_100_BIN2 OR DATALENGTH(i.[current_condition]) <> DATALENGTH(d.[current_condition]));
    END;
END;
