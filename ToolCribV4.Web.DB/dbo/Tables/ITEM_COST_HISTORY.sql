CREATE TABLE [dbo].[ITEM_COST_HISTORY] (
    [cost_id]            BIGINT          IDENTITY (1, 1) NOT NULL,
    [item_id]            BIGINT          NOT NULL,
    [unit_cost]          DECIMAL (19, 2) NOT NULL,
    [currency]           CHAR (3)        NOT NULL,
    [effective_from]     DATE            NOT NULL,
    [revision]           BIGINT          NOT NULL,
    [changed_by_user_id] BIGINT          NOT NULL,
    [recorded_at_utc]    DATETIME2 (7)   DEFAULT (sysutcdatetime()) NOT NULL,
    CONSTRAINT [PK_ITEM_COST_HISTORY] PRIMARY KEY CLUSTERED ([cost_id] ASC),
    CONSTRAINT [CK_ITEM_COST_HISTORY_1] CHECK ([unit_cost]>=(0)),
    CONSTRAINT [CK_ITEM_COST_HISTORY_2] CHECK ([revision]>(0)),
    CONSTRAINT [FK_ITEM_COST_HISTORY_changed_by_user_id] FOREIGN KEY ([changed_by_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_ITEM_COST_HISTORY_item_id] FOREIGN KEY ([item_id]) REFERENCES [dbo].[CATALOG_ITEM] ([item_id]),
    CONSTRAINT [UQ_ITEM_COST_HISTORY_1] UNIQUE NONCLUSTERED ([item_id] ASC, [effective_from] ASC, [revision] ASC)
);


GO
CREATE TRIGGER [dbo].[TR_ITEM_COST_HISTORY_immutable] ON [dbo].[ITEM_COST_HISTORY] INSTEAD OF UPDATE, DELETE AS
BEGIN
    SET NOCOUNT ON;
    THROW 51003, 'This table is append-only; corrections require new records.', 1;
END;
