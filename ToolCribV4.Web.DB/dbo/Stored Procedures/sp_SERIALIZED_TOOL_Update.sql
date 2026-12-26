
CREATE PROCEDURE [dbo].[sp_SERIALIZED_TOOL_Update]
    @tool_id BIGINT,
    @location_id BIGINT,
    @serial_number VARCHAR(100),
    @status VARCHAR(30),
    @current_condition VARCHAR(200),
    @ExpectedVersion BIGINT,
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @tool_id IS NULL OR @tool_id <= 0
    BEGIN
        RAISERROR(N'tool_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @location_id IS NULL OR @location_id <= 0
    BEGIN
        RAISERROR(N'location_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @serial_number IS NULL
    BEGIN
        RAISERROR(N'serial_number is required.', 16, 1);
        RETURN -1;
    END;
    IF @status IS NULL
    BEGIN
        RAISERROR(N'status is required.', 16, 1);
        RETURN -1;
    END;
    IF @current_condition IS NULL
    BEGIN
        RAISERROR(N'current_condition is required.', 16, 1);
        RETURN -1;
    END;
    IF @ExpectedVersion IS NULL OR @ExpectedVersion < 0
    BEGIN
        RAISERROR(N'ExpectedVersion must be nonnegative.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[LOCATION] WHERE [location_id] = @location_id)
            RAISERROR(N'location_id does not reference an existing LOCATION row.', 16, 1);
        UPDATE [dbo].[SERIALIZED_TOOL]
        SET [location_id] = @location_id,
            [serial_number] = @serial_number,
            [status] = @status,
            [current_condition] = @current_condition,
            [condition_version] = [condition_version] + CASE WHEN [current_condition] COLLATE Latin1_General_100_BIN2 <> @current_condition COLLATE Latin1_General_100_BIN2 OR DATALENGTH([current_condition]) <> DATALENGTH(@current_condition) THEN 1 ELSE 0 END
        WHERE [tool_id] = @tool_id AND [condition_version] = @ExpectedVersion;
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'SERIALIZED_TOOL row missing, conflicting, or protected from this update.', 16, 1);
        RETURN 0;
    END TRY
    BEGIN CATCH
        SET @RowsAffected = 0;
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        RAISERROR(N'%s', @ErrorSeverity, @ErrorState, @ErrorMessage);
        RETURN -1;
    END CATCH;
END;
