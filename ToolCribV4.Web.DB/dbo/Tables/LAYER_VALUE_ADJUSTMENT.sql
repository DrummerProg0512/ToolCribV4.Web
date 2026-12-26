CREATE TABLE [dbo].[LAYER_VALUE_ADJUSTMENT] (
    [adjustment_id]   BIGINT          IDENTITY (1, 1) NOT NULL,
    [layer_id]        BIGINT          NOT NULL,
    [actor_user_id]   BIGINT          NOT NULL,
    [amount_delta]    DECIMAL (19, 4) NOT NULL,
    [recorded_at_utc] DATETIME2 (7)   DEFAULT (sysutcdatetime()) NOT NULL,
    [reason]          VARCHAR (500)   NOT NULL,
    CONSTRAINT [PK_LAYER_VALUE_ADJUSTMENT] PRIMARY KEY CLUSTERED ([adjustment_id] ASC),
    CONSTRAINT [FK_LAYER_VALUE_ADJUSTMENT_actor_user_id] FOREIGN KEY ([actor_user_id]) REFERENCES [dbo].[USER] ([user_id]),
    CONSTRAINT [FK_LAYER_VALUE_ADJUSTMENT_layer_id] FOREIGN KEY ([layer_id]) REFERENCES [dbo].[ACQUISITION_LAYER] ([layer_id])
);


GO
CREATE NONCLUSTERED INDEX [IX_LAYER_VALUE_ADJUSTMENT_history]
    ON [dbo].[LAYER_VALUE_ADJUSTMENT]([layer_id] ASC, [recorded_at_utc] ASC, [adjustment_id] ASC);


GO
CREATE TRIGGER [dbo].[TR_LAYER_VALUE_ADJUSTMENT_immutable] ON [dbo].[LAYER_VALUE_ADJUSTMENT] INSTEAD OF UPDATE, DELETE AS
BEGIN
    SET NOCOUNT ON;
    THROW 51003, 'This table is append-only; corrections require new records.', 1;
END;
