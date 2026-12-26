CREATE TABLE [dbo].[INVENTORY_BALANCE] (
    [balance_id]       BIGINT          IDENTITY (1, 1) NOT NULL,
    [item_id]          BIGINT          NOT NULL,
    [location_id]      BIGINT          NOT NULL,
    [quantity_on_hand] DECIMAL (19, 4) NOT NULL,
    CONSTRAINT [PK_INVENTORY_BALANCE] PRIMARY KEY CLUSTERED ([balance_id] ASC),
    CONSTRAINT [CK_INVENTORY_BALANCE_1] CHECK ([quantity_on_hand]>=(0)),
    CONSTRAINT [FK_INVENTORY_BALANCE_item_id] FOREIGN KEY ([item_id]) REFERENCES [dbo].[CATALOG_ITEM] ([item_id]),
    CONSTRAINT [FK_INVENTORY_BALANCE_location_id] FOREIGN KEY ([location_id]) REFERENCES [dbo].[LOCATION] ([location_id]),
    CONSTRAINT [UQ_INVENTORY_BALANCE_1] UNIQUE NONCLUSTERED ([item_id] ASC, [location_id] ASC)
);

