CREATE TABLE [dbo].[MATERIAL_REQUEST_LINE] (
    [material_request_line_id] BIGINT          IDENTITY (1, 1) NOT NULL,
    [material_request_id]      BIGINT          NOT NULL,
    [item_id]                  BIGINT          NOT NULL,
    [requested_quantity]       DECIMAL (19, 4) NOT NULL,
    [currency]                 CHAR (3)        NOT NULL,
    [quoted_unit_cost]         DECIMAL (19, 4) NULL,
    [quoted_cost_at_utc]       DATETIME2 (7)   NULL,
    [line_note]                VARCHAR (500)   NULL,
    CONSTRAINT [PK_MATERIAL_REQUEST_LINE] PRIMARY KEY CLUSTERED ([material_request_line_id] ASC),
    CONSTRAINT [CK_MATERIAL_REQUEST_LINE_1] CHECK ([requested_quantity]>(0)),
    CONSTRAINT [CK_MATERIAL_REQUEST_LINE_2] CHECK ([quoted_unit_cost] IS NULL OR [quoted_unit_cost]>=(0)),
    CONSTRAINT [FK_MATERIAL_REQUEST_LINE_item_id] FOREIGN KEY ([item_id]) REFERENCES [dbo].[CATALOG_ITEM] ([item_id]),
    CONSTRAINT [FK_MATERIAL_REQUEST_LINE_material_request_id] FOREIGN KEY ([material_request_id]) REFERENCES [dbo].[MATERIAL_REQUEST] ([material_request_id]),
    CONSTRAINT [UQ_MATERIAL_REQUEST_LINE_1] UNIQUE NONCLUSTERED ([material_request_line_id] ASC, [item_id] ASC)
);


GO
CREATE NONCLUSTERED INDEX [IX_MATERIAL_REQUEST_LINE_parent]
    ON [dbo].[MATERIAL_REQUEST_LINE]([material_request_id] ASC, [material_request_line_id] ASC);

