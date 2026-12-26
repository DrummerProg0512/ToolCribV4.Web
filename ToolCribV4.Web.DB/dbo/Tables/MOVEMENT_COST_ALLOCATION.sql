CREATE TABLE [dbo].[MOVEMENT_COST_ALLOCATION] (
    [allocation_id]          BIGINT          IDENTITY (1, 1) NOT NULL,
    [movement_id]            BIGINT          NOT NULL,
    [layer_id]               BIGINT          NOT NULL,
    [reverses_allocation_id] BIGINT          NULL,
    [signed_quantity]        DECIMAL (19, 4) NOT NULL,
    CONSTRAINT [PK_MOVEMENT_COST_ALLOCATION] PRIMARY KEY CLUSTERED ([allocation_id] ASC),
    CONSTRAINT [CK_MOVEMENT_COST_ALLOCATION_1] CHECK ([signed_quantity]<>(0)),
    CONSTRAINT [CK_MOVEMENT_COST_ALLOCATION_2] CHECK ([reverses_allocation_id] IS NULL OR [reverses_allocation_id]<>[allocation_id]),
    CONSTRAINT [FK_MOVEMENT_COST_ALLOCATION_layer_id] FOREIGN KEY ([layer_id]) REFERENCES [dbo].[ACQUISITION_LAYER] ([layer_id]),
    CONSTRAINT [FK_MOVEMENT_COST_ALLOCATION_movement_id] FOREIGN KEY ([movement_id]) REFERENCES [dbo].[INVENTORY_MOVEMENT] ([movement_id]),
    CONSTRAINT [FK_MOVEMENT_COST_ALLOCATION_reverses_allocation_id] FOREIGN KEY ([reverses_allocation_id]) REFERENCES [dbo].[MOVEMENT_COST_ALLOCATION] ([allocation_id])
);


GO
CREATE NONCLUSTERED INDEX [IX_MOVEMENT_COST_ALLOCATION_movement]
    ON [dbo].[MOVEMENT_COST_ALLOCATION]([movement_id] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_MOVEMENT_COST_ALLOCATION_layer]
    ON [dbo].[MOVEMENT_COST_ALLOCATION]([layer_id] ASC, [allocation_id] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_MOVEMENT_COST_ALLOCATION_reverses]
    ON [dbo].[MOVEMENT_COST_ALLOCATION]([reverses_allocation_id] ASC);


GO
CREATE TRIGGER [dbo].[TR_MOVEMENT_COST_ALLOCATION_immutable] ON [dbo].[MOVEMENT_COST_ALLOCATION] INSTEAD OF UPDATE, DELETE AS
BEGIN
    SET NOCOUNT ON;
    THROW 51003, 'This table is append-only; corrections require new records.', 1;
END;
