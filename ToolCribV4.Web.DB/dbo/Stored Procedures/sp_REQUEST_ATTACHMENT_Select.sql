
CREATE PROCEDURE [dbo].[sp_REQUEST_ATTACHMENT_Select]
    @attachment_id BIGINT = NULL,
    @request_id BIGINT = NULL,
    @file_id BIGINT = NULL,
    @line_id BIGINT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @attachment_id IS NOT NULL
    BEGIN
        SELECT [attachment_id], [request_id], [file_id], [line_id]
        FROM [dbo].[REQUEST_ATTACHMENT]
        WHERE [attachment_id] = @attachment_id;
        RETURN;
    END;
    SELECT [attachment_id], [request_id], [file_id], [line_id]
    FROM [dbo].[REQUEST_ATTACHMENT]
    WHERE (@request_id IS NULL OR [request_id] = @request_id)
      AND (@file_id IS NULL OR [file_id] = @file_id)
      AND (@line_id IS NULL OR [line_id] = @line_id)
    ORDER BY [attachment_id];
END;
