CREATE TABLE [dbo].[REQUEST_ATTACHMENT] (
    [attachment_id] BIGINT IDENTITY (1, 1) NOT NULL,
    [request_id]    BIGINT NOT NULL,
    [file_id]       BIGINT NOT NULL,
    [line_id]       BIGINT NULL,
    CONSTRAINT [PK_REQUEST_ATTACHMENT] PRIMARY KEY CLUSTERED ([attachment_id] ASC),
    CONSTRAINT [FK_REQUEST_ATTACHMENT_file_id] FOREIGN KEY ([file_id]) REFERENCES [dbo].[FILE_METADATA] ([file_id]),
    CONSTRAINT [FK_REQUEST_ATTACHMENT_line_id] FOREIGN KEY ([line_id]) REFERENCES [dbo].[REQUEST_LINE] ([line_id]),
    CONSTRAINT [FK_REQUEST_ATTACHMENT_line_request] FOREIGN KEY ([line_id], [request_id]) REFERENCES [dbo].[REQUEST_LINE] ([line_id], [request_id]),
    CONSTRAINT [FK_REQUEST_ATTACHMENT_request_id] FOREIGN KEY ([request_id]) REFERENCES [dbo].[REQUEST] ([request_id])
);

