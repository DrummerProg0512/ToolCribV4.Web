CREATE TABLE [dbo].[LOCATION] (
    [location_id] BIGINT        IDENTITY (1, 1) NOT NULL,
    [name]        VARCHAR (200) NOT NULL,
    CONSTRAINT [PK_LOCATION] PRIMARY KEY CLUSTERED ([location_id] ASC)
);

