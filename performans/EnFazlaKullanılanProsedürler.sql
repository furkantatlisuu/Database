USE [VeritabaniAdiniz];
SELECT OBJECT_NAME (object_id) AS ProcedureName,
       execution_count,
       total_elapsed_time,
       total_worker_time
FROM sys.dm_exec_procedure_stats
ORDER BY execution_count DESC;