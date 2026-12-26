CREATE TABLE [dbo].[CATALOG_ITEM_ATTACHMENT] (
    [catalog_item_attachment_id] BIGINT       IDENTITY (1, 1) NOT NULL,
    [item_id]                    BIGINT       NOT NULL,
    [file_id]                    BIGINT       NOT NULL,
    [attachment_kind]            VARCHAR (30) NOT NULL,
    CONSTRAINT [PK_CATALOG_ITEM_ATTACHMENT] PRIMARY KEY CLUSTERED ([catalog_item_attachment_id] ASC),
    CONSTRAINT [FK_CATALOG_ITEM_ATTACHMENT_file_id] FOREIGN KEY ([file_id]) REFERENCES [dbo].[FILE_METADATA] ([file_id]),
    CONSTRAINT [FK_CATALOG_ITEM_ATTACHMENT_item_id] FOREIGN KEY ([item_id]) REFERENCES [dbo].[CATALOG_ITEM] ([item_id]),
    CONSTRAINT [UQ_CATALOG_ITEM_ATTACHMENT_1] UNIQUE NONCLUSTERED ([item_id] ASC, [file_id] ASC)
);

