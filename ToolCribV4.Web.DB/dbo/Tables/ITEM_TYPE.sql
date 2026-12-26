CREATE TABLE [dbo].[ITEM_TYPE] (
    [type_id]       BIGINT        IDENTITY (1, 1) NOT NULL,
    [name]          VARCHAR (200) NOT NULL,
    [tracking_kind] VARCHAR (30)  NOT NULL,
    CONSTRAINT [PK_ITEM_TYPE] PRIMARY KEY CLUSTERED ([type_id] ASC),
    CONSTRAINT [CK_ITEM_TYPE_1] CHECK ([tracking_kind]='TOOL' OR [tracking_kind]='CONSUMABLE')
);

