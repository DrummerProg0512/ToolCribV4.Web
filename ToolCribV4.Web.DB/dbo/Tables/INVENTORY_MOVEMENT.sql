CREATE TABLE [dbo].[INVENTORY_MOVEMENT] (
    [movement_id]             BIGINT          IDENTITY (1, 1) NOT NULL,
    [item_id]                 BIGINT          NOT NULL,
    [location_id]             BIGINT          NOT NULL,
    [tool_id]                 BIGINT          NULL,
    [loan_id]                 BIGINT          NULL,
    [line_id]                 BIGINT          NULL,
    [actor_user_id]           BIGINT          NOT NULL,
    [inventory_movement_type] BIGINT          NOT NULL,
    [signed_quantity]         DECIMAL (19, 4) NOT NULL,
    [occurred_at]             DATETIME2 (7)   DEFAULT (sysutcdatetime()) NOT NULL,
    [procurement_line_id]     BIGINT          NULL,
    CONSTRAINT [PK_INVENTORY_MOVEMENT] PRIMARY KEY CLUSTERED ([movement_id] ASC),
    CONSTRAINT [CK_INVENTORY_MOVEMENT_1] CHECK ([signed_quantity]<>(0)),
    CONSTRAINT [CK_INVENTORY_MOVEMENT_2] CHECK ([loan_id] IS NULL OR [tool_id] IS NOT NULL),
    CONSTRAINT [FK_INVENTORY_MOVEMENT_actor_user_id] FOREIGN KEY ([actor_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_INVENTORY_MOVEMENT_inventory_movement_type] FOREIGN KEY ([inventory_movement_type]) REFERENCES [dbo].[INVENTORY_MOVEMENT_TYPE] ([inventory_movement_type_id]),
    CONSTRAINT [FK_INVENTORY_MOVEMENT_item_id] FOREIGN KEY ([item_id]) REFERENCES [dbo].[CATALOG_ITEM] ([item_id]),
    CONSTRAINT [FK_INVENTORY_MOVEMENT_line_id] FOREIGN KEY ([line_id]) REFERENCES [dbo].[REQUEST_LINE] ([line_id]),
    CONSTRAINT [FK_INVENTORY_MOVEMENT_loan_id] FOREIGN KEY ([loan_id]) REFERENCES [dbo].[TOOL_LOAN] ([loan_id]),
    CONSTRAINT [FK_INVENTORY_MOVEMENT_location_id] FOREIGN KEY ([location_id]) REFERENCES [dbo].[LOCATION] ([location_id]),
    CONSTRAINT [FK_INVENTORY_MOVEMENT_procurement_line_id] FOREIGN KEY ([procurement_line_id]) REFERENCES [dbo].[MATERIAL_REQUEST_LINE] ([material_request_line_id]),
    CONSTRAINT [FK_INVENTORY_MOVEMENT_tool_id] FOREIGN KEY ([tool_id]) REFERENCES [dbo].[SERIALIZED_TOOL] ([tool_id]),
    CONSTRAINT [FK_MOVEMENT_loan_tool] FOREIGN KEY ([loan_id], [tool_id]) REFERENCES [dbo].[TOOL_LOAN] ([loan_id], [tool_id]),
    CONSTRAINT [FK_MOVEMENT_procurement_item] FOREIGN KEY ([procurement_line_id], [item_id]) REFERENCES [dbo].[MATERIAL_REQUEST_LINE] ([material_request_line_id], [item_id]),
    CONSTRAINT [FK_MOVEMENT_tool_item] FOREIGN KEY ([tool_id], [item_id]) REFERENCES [dbo].[SERIALIZED_TOOL] ([tool_id], [item_id]),
    CONSTRAINT [UQ_INVENTORY_MOVEMENT_1] UNIQUE NONCLUSTERED ([movement_id] ASC, [item_id] ASC)
);


GO
CREATE NONCLUSTERED INDEX [IX_INVENTORY_MOVEMENT_procurement_time]
    ON [dbo].[INVENTORY_MOVEMENT]([procurement_line_id] ASC, [occurred_at] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_INVENTORY_MOVEMENT_type]
    ON [dbo].[INVENTORY_MOVEMENT]([inventory_movement_type] ASC);


GO
CREATE TRIGGER [dbo].[TR_INVENTORY_MOVEMENT_active_type] ON [dbo].[INVENTORY_MOVEMENT] AFTER INSERT AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted i JOIN [dbo].[INVENTORY_MOVEMENT_TYPE] t WITH (UPDLOCK, HOLDLOCK)
               ON t.[inventory_movement_type_id] = i.[inventory_movement_type] WHERE t.[is_active] = 0)
        THROW 51004, 'New movements require an active movement type.', 1;
END;

GO
CREATE TRIGGER [dbo].[TR_INVENTORY_MOVEMENT_immutable] ON [dbo].[INVENTORY_MOVEMENT] INSTEAD OF UPDATE, DELETE AS
BEGIN
    SET NOCOUNT ON;
    THROW 51003, 'This table is append-only; corrections require new records.', 1;
END;
