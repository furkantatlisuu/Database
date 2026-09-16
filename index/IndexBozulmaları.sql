USE [VeritabaniAdiniz];
SELECT OBJECT_NAME (ps.object_id) AS TableName,
       i.name AS IndexName,
       ps.avg_fragmentation_in_percent,
       i.type_desc,
       ps.page_count
FROM sys.dm_db_index_physical_stats (DB_ID (), NULL, NULL, NULL, 'LIMITED') ps
     INNER JOIN sys.indexes i ON ps.object_id = i.object_id
                                 AND ps.index_id = i.index_id
WHERE ps.page_count > 1000 -- küçük indexleri dışla
      AND i.type_desc IN ( 'CLUSTERED', 'NONCLUSTERED' )
      AND ps.avg_fragmentation_in_percent > 1
ORDER BY ps.avg_fragmentation_in_percent DESC;