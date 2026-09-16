DECLARE @current_primary NVARCHAR(100);
DECLARE @previous_primary NVARCHAR(100) = N'SQLNODE1';
DECLARE @slack_webhook NVARCHAR(255) = N'YOUR_SLACK_WEBHOOK_URL';
SELECT @current_primary = r.replica_server_name
FROM sys.dm_hadr_availability_replica_states ars
JOIN sys.availability_replicas r ON ars.replica_id = r.replica_id
WHERE ars.role_desc = 'PRIMARY';
IF @current_primary != @previous_primary
BEGIN
DECLARE @message NVARCHAR(500)
SET @message =
    N'Primary makine değişti: ' + @previous_primary + N' -> '
    + @current_primary;
EXEC msdb.dbo.sp_send_dbmail @profile_name = 'HotmailProfile',
                             @recipients = @slack_webhook,
                             @subject = 'SQL Server Primary Change Notification',
                             @body = @message;
END;
ELSE IF @current_primary = @previous_primary
BEGIN
SELECT 'Sistem Sorunsuz.' AS Result;
END;