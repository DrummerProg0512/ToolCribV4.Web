CREATE TABLE [dbo].[VENDOR_ITEM] (
    [vendor_item_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [vendor_id]      BIGINT        NOT NULL,
    [item_id]        BIGINT        NOT NULL,
    [vendor_sku]     VARCHAR (100) NOT NULL,
    CONSTRAINT [PK_VENDOR_ITEM] PRIMARY KEY CLUSTERED ([vendor_item_id] ASC),
    CONSTRAINT [FK_VENDOR_ITEM_item_id] FOREIGN KEY ([item_id]) REFERENCES [dbo].[CATALOG_ITEM] ([item_id]),
    CONSTRAINT [FK_VENDOR_ITEM_vendor_id] FOREIGN KEY ([vendor_id]) REFERENCES [dbo].[VENDOR] ([vendor_id])
);

