USE [VeritabaniAdiniz];

SET NOCOUNT ON;

;WITH Missing
AS (SELECT DB_NAME (mid.database_id) AS DatabaseName,
           OBJECT_SCHEMA_NAME (mid.object_id, mid.database_id) AS SchemaName,
           OBJECT_NAME (mid.object_id, mid.database_id) AS TableName,
           migs.user_seeks,
           migs.user_scans,
           migs.avg_total_user_cost,
           migs.avg_user_impact,
           migs.last_user_seek,
           mid.equality_columns,
           mid.inequality_columns,
           mid.included_columns,
           CAST (migs.user_seeks * migs.avg_total_user_cost * (migs.avg_user_impact / 100.0) AS DECIMAL(38, 2)) AS BenefitScore,
           mid.statement
    FROM sys.dm_db_missing_index_group_stats AS migs
         JOIN sys.dm_db_missing_index_groups AS mig ON migs.group_handle = mig.index_group_handle
         JOIN sys.dm_db_missing_index_details AS mid ON mig.index_handle = mid.index_handle
    WHERE mid.database_id = DB_ID ())
SELECT TOP (100)
       BenefitScore,
       user_seeks,
       user_scans,
       DatabaseName,
       TableName,
       avg_total_user_cost,
       last_user_seek,
       equality_columns,
       inequality_columns,
       included_columns
FROM Missing
ORDER BY BenefitScore DESC,
         last_user_seek DESC;