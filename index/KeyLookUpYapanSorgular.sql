SET NOCOUNT ON;

SELECT TOP (50)
       DB_NAME (st.dbid) AS DatabaseName,
       qs.execution_count,
       qs.total_logical_reads,
       qs.total_elapsed_time,
       qs.total_worker_time,
       SUBSTRING (   st.text, (qs.statement_start_offset / 2) + 1, ((CASE qs.statement_end_offset
                                                                         WHEN -1 THEN DATALENGTH (st.text)
                                                                         ELSE qs.statement_end_offset
                                                                         END - qs.statement_start_offset
                                                                    ) / 2
                                                                   ) + 1
                 ) AS StatementText
FROM sys.dm_exec_query_stats qs
     CROSS APPLY sys.dm_exec_sql_text (qs.sql_handle) st
WHERE st.dbid = DB_ID ()
ORDER BY qs.total_logical_reads DESC;