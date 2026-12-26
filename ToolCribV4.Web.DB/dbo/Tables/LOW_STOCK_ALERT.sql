CREATE TABLE [dbo].[LOW_STOCK_ALERT] (
    [alert_id]          BIGINT          IDENTITY (1, 1) NOT NULL,
    [threshold_id]      BIGINT          NOT NULL,
    [observed_quantity] DECIMAL (19, 4) NOT NULL,
    [occurred_at]       DATETIME2 (7)   DEFAULT (sysutcdatetime()) NOT NULL,
    [status]            VARCHAR (30)    NOT NULL,
    CONSTRAINT [PK_LOW_STOCK_ALERT] PRIMARY KEY CLUSTERED ([alert_id] ASC),
    CONSTRAINT [FK_LOW_STOCK_ALERT_threshold_id] FOREIGN KEY ([threshold_id]) REFERENCES [dbo].[STOCK_THRESHOLD] ([threshold_id])
);

