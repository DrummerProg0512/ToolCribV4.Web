CREATE TABLE [dbo].[CATEGORY] (
    [category_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [name]        VARCHAR (200) NOT NULL,
    CONSTRAINT [PK_CATEGORY] PRIMARY KEY CLUSTERED ([category_id] ASC)
);

