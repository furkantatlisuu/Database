SELECT TOP 20
       t.session_id,
       t.task_state,
       r.command,
       r.wait_type,
       s.program_name,
       s.host_name,
       s.login_name,
       r.cpu_time / 1000 AS cpu_sec,
       LEFT(st.text, 200) AS query_text
FROM sys.dm_os_tasks t
     LEFT JOIN sys.dm_exec_requests r ON t.session_id = r.session_id
     LEFT JOIN sys.dm_exec_sessions s ON t.session_id = s.session_id
     OUTER APPLY sys.dm_exec_sql_text (r.sql_handle) st
WHERE t.task_state = 'RUNNING'
ORDER BY t.session_id;