SET NOCOUNT ON;

SELECT TOP (50)
       qt.query_sql_text,
       SUM (rs.avg_cpu_time * rs.count_executions) AS total_cpu,
       SUM (rs.count_executions) AS executions,
       MAX (rs.last_execution_time) AS last_execution_time
FROM sys.query_store_query q
     JOIN sys.query_store_query_text qt ON qt.query_text_id = q.query_text_id
     JOIN sys.query_store_plan p ON p.query_id = q.query_id
     JOIN sys.query_store_runtime_stats rs ON rs.plan_id = p.plan_id
GROUP BY qt.query_sql_text
ORDER BY total_cpu DESC;