DECLARE @sql NVARCHAR(MAX),
        @obj NVARCHAR(300),
        @idx NVARCHAR(200),
        @frag FLOAT;

DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
SELECT QUOTENAME (s.name) + '.' + QUOTENAME (o.name),
       QUOTENAME (i.name),
       ps.avg_fragmentation_in_percent
FROM sys.dm_db_index_physical_stats (DB_ID (), NULL, NULL, NULL, 'LIMITED') ps
     JOIN sys.indexes i ON i.object_id = ps.object_id
                           AND i.index_id = ps.index_id
     JOIN sys.objects o ON o.object_id = ps.object_id
     JOIN sys.schemas s ON s.schema_id = o.schema_id
WHERE i.index_id > 0
      AND i.is_disabled = 0
      AND ps.page_count >= 1
      AND ps.avg_fragmentation_in_percent >= 1
      AND o.is_ms_shipped = 0;

OPEN cur;
FETCH NEXT FROM cur
INTO @obj,
     @idx,
     @frag;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql
        = CASE
              WHEN @frag >= 1 THEN
                  N'ALTER INDEX ' + @idx + N' ON ' + @obj + N' REBUILD WITH (ONLINE = ON, MAXDOP = 4);'
              ELSE N'ALTER INDEX ' + @idx + N' ON ' + @obj + N' REORGANIZE;'
              END;
    PRINT @sql;
    EXEC sp_executesql @sql;
    FETCH NEXT FROM cur
    INTO @obj,
         @idx,
         @frag;
END;
CLOSE cur;
DEALLOCATE cur;