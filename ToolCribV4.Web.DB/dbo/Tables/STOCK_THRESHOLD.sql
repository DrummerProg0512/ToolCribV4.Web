CREATE TABLE [dbo].[STOCK_THRESHOLD] (
    [threshold_id]     BIGINT          IDENTITY (1, 1) NOT NULL,
    [item_id]          BIGINT          NOT NULL,
    [location_id]      BIGINT          NOT NULL,
    [minimum_quantity] DECIMAL (19, 4) NOT NULL,
    CONSTRAINT [PK_STOCK_THRESHOLD] PRIMARY KEY CLUSTERED ([threshold_id] ASC),
    CONSTRAINT [CK_STOCK_THRESHOLD_1] CHECK ([minimum_quantity]>=(0)),
    CONSTRAINT [FK_STOCK_THRESHOLD_item_id] FOREIGN KEY ([item_id]) REFERENCES [dbo].[CATALOG_ITEM] ([item_id]),
    CONSTRAINT [FK_STOCK_THRESHOLD_location_id] FOREIGN KEY ([location_id]) REFERENCES [dbo].[LOCATION] ([location_id]),
    CONSTRAINT [UQ_STOCK_THRESHOLD_1] UNIQUE NONCLUSTERED ([item_id] ASC, [location_id] ASC)
);

