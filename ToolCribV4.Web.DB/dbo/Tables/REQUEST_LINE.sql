CREATE TABLE [dbo].[REQUEST_LINE] (
    [line_id]              BIGINT          IDENTITY (1, 1) NOT NULL,
    [request_id]           BIGINT          NOT NULL,
    [item_id]              BIGINT          NOT NULL,
    [quantity]             DECIMAL (19, 4) NOT NULL,
    [submitted_unit_cost]  DECIMAL (19, 2) NULL,
    [currency]             CHAR (3)        NULL,
    [submitted_line_total] DECIMAL (19, 2) NULL,
    [delivered_quantity]   DECIMAL (19, 4) CONSTRAINT [DF_REQUEST_LINE_delivered_quantity] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_REQUEST_LINE] PRIMARY KEY CLUSTERED ([line_id] ASC),
    CONSTRAINT [CK_REQUEST_LINE_1] CHECK ([quantity]>(0)),
    CONSTRAINT [CK_REQUEST_LINE_2] CHECK ([submitted_unit_cost] IS NULL OR [submitted_unit_cost]>=(0)),
    CONSTRAINT [CK_REQUEST_LINE_3] CHECK ([submitted_line_total] IS NULL OR [submitted_line_total]>=(0)),
    CONSTRAINT [CK_REQUEST_LINE_delivered_quantity] CHECK ([delivered_quantity]>=(0) AND [delivered_quantity]<=[quantity]),
    CONSTRAINT [FK_REQUEST_LINE_item_id] FOREIGN KEY ([item_id]) REFERENCES [dbo].[CATALOG_ITEM] ([item_id]),
    CONSTRAINT [FK_REQUEST_LINE_request_id] FOREIGN KEY ([request_id]) REFERENCES [dbo].[REQUEST] ([request_id]),
    CONSTRAINT [UQ_REQUEST_LINE_1] UNIQUE NONCLUSTERED ([line_id] ASC, [request_id] ASC)
);


GO
CREATE TRIGGER [dbo].[TR_REQUEST_LINE_initial_delivery]
        ON [dbo].[REQUEST_LINE] AFTER INSERT AS
        BEGIN
            SET NOCOUNT ON;
            IF EXISTS (SELECT 1 FROM inserted WHERE [delivered_quantity] <> 0)
                THROW 51006, 'New request lines must start with zero delivered quantity.', 1;
        END;