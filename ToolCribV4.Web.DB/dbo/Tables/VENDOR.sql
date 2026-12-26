CREATE TABLE [dbo].[VENDOR] (
    [vendor_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [name]      VARCHAR (200) NOT NULL,
    CONSTRAINT [PK_VENDOR] PRIMARY KEY CLUSTERED ([vendor_id] ASC)
);

