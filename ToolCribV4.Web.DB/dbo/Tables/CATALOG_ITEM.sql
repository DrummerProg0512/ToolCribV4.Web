CREATE TABLE [dbo].[CATALOG_ITEM] (
    [item_id]         BIGINT        IDENTITY (1, 1) NOT NULL,
    [category_id]     BIGINT        NOT NULL,
    [type_id]         BIGINT        NOT NULL,
    [brand_id]        BIGINT        NOT NULL,
    [description]     VARCHAR (500) NOT NULL,
    [unit_of_measure] VARCHAR (30)  NOT NULL,
    CONSTRAINT [PK_CATALOG_ITEM] PRIMARY KEY CLUSTERED ([item_id] ASC),
    CONSTRAINT [FK_CATALOG_ITEM_brand_id] FOREIGN KEY ([brand_id]) REFERENCES [dbo].[BRAND] ([brand_id]),
    CONSTRAINT [FK_CATALOG_ITEM_category_id] FOREIGN KEY ([category_id]) REFERENCES [dbo].[CATEGORY] ([category_id]),
    CONSTRAINT [FK_CATALOG_ITEM_type_id] FOREIGN KEY ([type_id]) REFERENCES [dbo].[ITEM_TYPE] ([type_id])
);

