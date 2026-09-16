USE [VeritabaniAdiniz];
SET NOCOUNT ON;

SELECT TOP (200)
       s.name AS SchemaName,
       t.name AS TableName,
       i.name AS IndexName,
       i.type_desc,
       COALESCE (us.user_seeks, 0) AS user_seeks,
       COALESCE (us.user_scans, 0) AS user_scans,
       COALESCE (us.user_lookups, 0) AS user_lookups,
       COALESCE (us.user_updates, 0) AS user_updates,
       us.last_user_seek,
       us.last_user_scan,
       us.last_user_lookup,
       us.last_user_update
FROM sys.tables t
     JOIN sys.schemas s ON s.schema_id = t.schema_id
     JOIN sys.indexes i ON i.object_id = t.object_id
     LEFT JOIN sys.dm_db_index_usage_stats us ON us.database_id = DB_ID ()
                                                 AND us.object_id = i.object_id
                                                 AND us.index_id = i.index_id
WHERE i.index_id > 0
      AND i.is_primary_key = 0
      AND i.is_unique_constraint = 0
      AND COALESCE (us.user_seeks, 0) = 0
      AND COALESCE (us.user_scans, 0) = 0
      AND COALESCE (us.user_lookups, 0) = 0
ORDER BY COALESCE (us.user_updates, 0) DESC,
         t.name,
         i.name;