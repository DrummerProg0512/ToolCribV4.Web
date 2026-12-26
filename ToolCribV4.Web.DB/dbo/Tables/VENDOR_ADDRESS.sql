CREATE TABLE [dbo].[VENDOR_ADDRESS] (
    [address_id]          BIGINT        IDENTITY (1, 1) NOT NULL,
    [vendor_id]           BIGINT        NOT NULL,
    [address_type]        VARCHAR (30)  NOT NULL,
    [address_line1]       VARCHAR (200) NOT NULL,
    [address_line2]       VARCHAR (200) NULL,
    [locality]            VARCHAR (100) NULL,
    [administrative_area] VARCHAR (100) NULL,
    [postal_code]         VARCHAR (30)  NULL,
    [country_code]        CHAR (2)      NULL,
    [is_primary]          BIT           NOT NULL,
    [is_active]           BIT           NOT NULL,
    CONSTRAINT [PK_VENDOR_ADDRESS] PRIMARY KEY CLUSTERED ([address_id] ASC),
    CONSTRAINT [FK_VENDOR_ADDRESS_vendor_id] FOREIGN KEY ([vendor_id]) REFERENCES [dbo].[VENDOR] ([vendor_id])
);


GO
CREATE NONCLUSTERED INDEX [IX_VENDOR_ADDRESS_lookup]
    ON [dbo].[VENDOR_ADDRESS]([vendor_id] ASC, [is_active] ASC, [address_type] ASC);

