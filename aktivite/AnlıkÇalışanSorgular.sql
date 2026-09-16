SELECT text,
       command,
       status,
       database_id,
       user_id,
       reads,
       writes,
       logical_reads
FROM sys.dm_exec_requests
     CROSS APPLY sys.dm_exec_sql_text (sql_handle);