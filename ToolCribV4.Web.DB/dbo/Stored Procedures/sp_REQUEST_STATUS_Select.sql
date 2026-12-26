
CREATE PROCEDURE [dbo].[sp_REQUEST_STATUS_Select]
    @status_code VARCHAR(30) = NULL,
    @label VARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @status_code IS NOT NULL
    BEGIN
        SELECT [status_code], [label]
        FROM [dbo].[REQUEST_STATUS]
        WHERE [status_code] = @status_code;
        RETURN;
    END;
    SELECT [status_code], [label]
    FROM [dbo].[REQUEST_STATUS]
    WHERE (@label IS NULL OR [label] = @label)
    ORDER BY [status_code];
END;
