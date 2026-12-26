CREATE TABLE [dbo].[LAYER_BALANCE] (
    [layer_balance_id] BIGINT          IDENTITY (1, 1) NOT NULL,
    [layer_id]         BIGINT          NOT NULL,
    [location_id]      BIGINT          NOT NULL,
    [quantity_on_hand] DECIMAL (19, 4) NOT NULL,
    [balance_version]  BIGINT          NOT NULL,
    CONSTRAINT [PK_LAYER_BALANCE] PRIMARY KEY CLUSTERED ([layer_balance_id] ASC),
    CONSTRAINT [CK_LAYER_BALANCE_1] CHECK ([quantity_on_hand]>=(0)),
    CONSTRAINT [CK_LAYER_BALANCE_2] CHECK ([balance_version]>=(0)),
    CONSTRAINT [FK_LAYER_BALANCE_layer_id] FOREIGN KEY ([layer_id]) REFERENCES [dbo].[ACQUISITION_LAYER] ([layer_id]),
    CONSTRAINT [FK_LAYER_BALANCE_location_id] FOREIGN KEY ([location_id]) REFERENCES [dbo].[LOCATION] ([location_id]),
    CONSTRAINT [UQ_LAYER_BALANCE_1] UNIQUE NONCLUSTERED ([layer_id] ASC, [location_id] ASC)
);

