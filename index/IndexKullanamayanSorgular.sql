SET NOCOUNT ON;

SELECT TOP (50)
       qs.execution_count,
       qs.total_logical_reads,
       qs.total_worker_time,
       CONVERT (XML, qp.query_plan) AS QueryPlanXml
FROM sys.dm_exec_query_stats qs
     CROSS APPLY sys.dm_exec_query_plan (qs.plan_handle) qp
ORDER BY qs.total_logical_reads DESC;