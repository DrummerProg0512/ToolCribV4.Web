CREATE TABLE [dbo].[FILE_METADATA] (
    [file_id]     BIGINT        IDENTITY (1, 1) NOT NULL,
    [storage_key] VARCHAR (500) NOT NULL,
    [filename]    VARCHAR (255) NOT NULL,
    [media_type]  VARCHAR (255) NOT NULL,
    [size]        BIGINT        NOT NULL,
    [uploaded_at] DATETIME2 (7) DEFAULT (sysutcdatetime()) NOT NULL,
    CONSTRAINT [PK_FILE_METADATA] PRIMARY KEY CLUSTERED ([file_id] ASC),
    CONSTRAINT [CK_FILE_METADATA_1] CHECK ([size]>=(0))
);

