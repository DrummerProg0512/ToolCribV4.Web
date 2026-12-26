CREATE TABLE [dbo].[INVENTORY_MOVEMENT_TYPE] (
    [inventory_movement_type_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [code]                       VARCHAR (30)  NOT NULL,
    [description]                VARCHAR (200) NOT NULL,
    [is_active]                  BIT           NOT NULL,
    CONSTRAINT [PK_INVENTORY_MOVEMENT_TYPE] PRIMARY KEY CLUSTERED ([inventory_movement_type_id] ASC),
    CONSTRAINT [CK_INVENTORY_MOVEMENT_TYPE_1] CHECK (len(ltrim(rtrim([code])))>(0)),
    CONSTRAINT [UQ_INVENTORY_MOVEMENT_TYPE_1] UNIQUE NONCLUSTERED ([code] ASC)
);


GO
CREATE TRIGGER [dbo].[TR_INVENTORY_MOVEMENT_TYPE_stable_code] ON [dbo].[INVENTORY_MOVEMENT_TYPE] AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted i JOIN deleted d ON d.[inventory_movement_type_id] = i.[inventory_movement_type_id]
               WHERE i.[code] COLLATE Latin1_General_100_BIN2 <> d.[code] COLLATE Latin1_General_100_BIN2 OR DATALENGTH(i.[code]) <> DATALENGTH(d.[code]))
        THROW 51005, 'Movement type codes are stable; add a new type instead.', 1;
END;
