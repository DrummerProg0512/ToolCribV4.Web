CREATE TABLE [dbo].[BRAND] (
    [brand_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [name]     VARCHAR (200) NOT NULL,
    CONSTRAINT [PK_BRAND] PRIMARY KEY CLUSTERED ([brand_id] ASC)
);

