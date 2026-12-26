CREATE TABLE [dbo].[VENDOR_CONTACT_POINT] (
    [contact_point_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [vendor_id]        BIGINT        NOT NULL,
    [contact_type]     VARCHAR (20)  NOT NULL,
    [contact_value]    VARCHAR (320) NOT NULL,
    [phone_extension]  VARCHAR (10)  NULL,
    [label]            VARCHAR (100) NULL,
    [is_primary]       BIT           NOT NULL,
    [is_active]        BIT           NOT NULL,
    CONSTRAINT [PK_VENDOR_CONTACT_POINT] PRIMARY KEY CLUSTERED ([contact_point_id] ASC),
    CONSTRAINT [CK_VENDOR_CONTACT_POINT_1] CHECK ([contact_type]='email' OR [contact_type]='phone'),
    CONSTRAINT [CK_VENDOR_CONTACT_POINT_2] CHECK ([contact_type]='phone' OR [phone_extension] IS NULL),
    CONSTRAINT [FK_VENDOR_CONTACT_POINT_vendor_id] FOREIGN KEY ([vendor_id]) REFERENCES [dbo].[VENDOR] ([vendor_id])
);


GO
CREATE NONCLUSTERED INDEX [IX_VENDOR_CONTACT_POINT_lookup]
    ON [dbo].[VENDOR_CONTACT_POINT]([vendor_id] ASC, [is_active] ASC, [contact_type] ASC);

