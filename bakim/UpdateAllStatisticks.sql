DECLARE @t NVARCHAR(300),
        @sql NVARCHAR(MAX);

DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
SELECT QUOTENAME (s.name) + '.' + QUOTENAME (t.name)
FROM sys.tables t
     JOIN sys.schemas s ON s.schema_id = t.schema_id
WHERE t.is_ms_shipped = 0;

OPEN cur;
FETCH NEXT FROM cur
INTO @t;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'UPDATE STATISTICS ' + @t + N' WITH FULLSCAN;';
    PRINT @sql;
    EXEC sp_executesql @sql;
    FETCH NEXT FROM cur
    INTO @t;
END;
CLOSE cur;
DEALLOCATE cur;