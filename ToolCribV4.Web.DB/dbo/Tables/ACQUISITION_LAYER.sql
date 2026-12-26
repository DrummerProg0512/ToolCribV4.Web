CREATE TABLE [dbo].[ACQUISITION_LAYER] (
    [layer_id]           BIGINT          IDENTITY (1, 1) NOT NULL,
    [item_id]            BIGINT          NOT NULL,
    [origin_movement_id] BIGINT          NOT NULL,
    [unit_cost]          DECIMAL (19, 4) NOT NULL,
    [currency]           CHAR (3)        NOT NULL,
    [acquired_quantity]  DECIMAL (19, 4) NOT NULL,
    [acquired_at_utc]    DATETIME2 (7)   DEFAULT (sysutcdatetime()) NOT NULL,
    CONSTRAINT [PK_ACQUISITION_LAYER] PRIMARY KEY CLUSTERED ([layer_id] ASC),
    CONSTRAINT [CK_ACQUISITION_LAYER_1] CHECK ([unit_cost]>=(0)),
    CONSTRAINT [CK_ACQUISITION_LAYER_2] CHECK ([acquired_quantity]>(0)),
    CONSTRAINT [FK_ACQUISITION_LAYER_item_id] FOREIGN KEY ([item_id]) REFERENCES [dbo].[CATALOG_ITEM] ([item_id]),
    CONSTRAINT [FK_ACQUISITION_LAYER_movement_item] FOREIGN KEY ([origin_movement_id], [item_id]) REFERENCES [dbo].[INVENTORY_MOVEMENT] ([movement_id], [item_id]),
    CONSTRAINT [FK_ACQUISITION_LAYER_origin_movement_id] FOREIGN KEY ([origin_movement_id]) REFERENCES [dbo].[INVENTORY_MOVEMENT] ([movement_id]),
    CONSTRAINT [UQ_ACQUISITION_LAYER_1] UNIQUE NONCLUSTERED ([origin_movement_id] ASC),
    CONSTRAINT [UQ_ACQUISITION_LAYER_2] UNIQUE NONCLUSTERED ([layer_id] ASC, [item_id] ASC)
);


GO
CREATE TRIGGER [dbo].[TR_ACQUISITION_LAYER_immutable] ON [dbo].[ACQUISITION_LAYER] INSTEAD OF UPDATE, DELETE AS
BEGIN
    SET NOCOUNT ON;
    THROW 51003, 'This table is append-only; corrections require new records.', 1;
END;
