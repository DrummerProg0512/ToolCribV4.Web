
CREATE PROCEDURE [dbo].[sp_REQUEST_LINE_Update]
    @line_id BIGINT,
    @quantity DECIMAL(19,4),
    @submitted_unit_cost DECIMAL(19,2),
    @currency CHAR(3),
    @submitted_line_total DECIMAL(19,2),
    @delivered_quantity DECIMAL(19,4),
    @ExpectedDeliveredQuantity DECIMAL(19,4),
    @RowsAffected INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @RowsAffected = 0;
    IF @line_id IS NULL OR @line_id <= 0
    BEGIN
        RAISERROR(N'line_id is required and must be positive.', 16, 1);
        RETURN -1;
    END;
    IF @quantity IS NULL
    BEGIN
        RAISERROR(N'quantity is required.', 16, 1);
        RETURN -1;
    END;
    IF @delivered_quantity IS NULL
    BEGIN
        RAISERROR(N'delivered_quantity is required.', 16, 1);
        RETURN -1;
    END;
    IF @ExpectedDeliveredQuantity IS NULL OR @ExpectedDeliveredQuantity < 0
    BEGIN
        RAISERROR(N'ExpectedDeliveredQuantity must be nonnegative.', 16, 1);
        RETURN -1;
    END;
    BEGIN TRY
        UPDATE l
        SET [quantity] = @quantity,
            [submitted_unit_cost] = @submitted_unit_cost,
            [currency] = @currency,
            [submitted_line_total] = @submitted_line_total,
            [delivered_quantity] = @delivered_quantity
        FROM [dbo].[REQUEST_LINE] l
        JOIN [dbo].[REQUEST] r WITH (UPDLOCK, HOLDLOCK) ON r.[request_id] = l.[request_id]
        WHERE l.[line_id] = @line_id AND l.[delivered_quantity] = @ExpectedDeliveredQuantity
          AND (r.[submitted_at] IS NULL OR
               (l.[quantity] = @quantity
                AND ([submitted_unit_cost] = @submitted_unit_cost OR ([submitted_unit_cost] IS NULL AND @submitted_unit_cost IS NULL))
                AND ([submitted_line_total] = @submitted_line_total OR ([submitted_line_total] IS NULL AND @submitted_line_total IS NULL))
                AND ((l.[currency] IS NULL AND @currency IS NULL) OR
                     (l.[currency] COLLATE Latin1_General_100_BIN2 = @currency COLLATE Latin1_General_100_BIN2
                      AND DATALENGTH(l.[currency]) = DATALENGTH(@currency)))));
        SET @RowsAffected = @@ROWCOUNT;
        IF @RowsAffected = 0
            RAISERROR(N'REQUEST_LINE row missing, conflicting, or protected from this update.', 16, 1);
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
