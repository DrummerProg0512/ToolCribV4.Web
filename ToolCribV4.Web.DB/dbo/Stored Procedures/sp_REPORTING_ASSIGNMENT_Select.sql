
CREATE PROCEDURE [dbo].[sp_REPORTING_ASSIGNMENT_Select]
    @assignment_id BIGINT = NULL,
    @subject_user_id BIGINT = NULL,
    @approver_user_id BIGINT = NULL,
    @org_unit_id BIGINT = NULL,
    @role VARCHAR(30) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @assignment_id IS NOT NULL
    BEGIN
        SELECT [assignment_id], [subject_user_id], [approver_user_id], [org_unit_id], [role], [effective_from], [effective_to]
        FROM [dbo].[REPORTING_ASSIGNMENT]
        WHERE [assignment_id] = @assignment_id;
        RETURN;
    END;
    SELECT [assignment_id], [subject_user_id], [approver_user_id], [org_unit_id], [role], [effective_from], [effective_to]
    FROM [dbo].[REPORTING_ASSIGNMENT]
    WHERE (@subject_user_id IS NULL OR [subject_user_id] = @subject_user_id)
      AND (@approver_user_id IS NULL OR [approver_user_id] = @approver_user_id)
      AND (@org_unit_id IS NULL OR [org_unit_id] = @org_unit_id)
      AND (@role IS NULL OR [role] = @role)
    ORDER BY [assignment_id];
END;
