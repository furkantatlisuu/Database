SELECT (a.cntr_value * 1.0 / b.cntr_value) * 100.0 AS BufferCacheHitRatio
FROM sys.dm_os_performance_counters a
     JOIN
     (
         SELECT cntr_value,
                object_name
         FROM sys.dm_os_performance_counters
         WHERE counter_name = 'Buffer cache hit ratio base'
               AND object_name = 'SQLServer:Buffer Manager'
     ) b ON a.object_name = b.object_name
WHERE a.counter_name = 'Buffer cache hit ratio'
      AND a.object_name = 'SQLServer:Buffer Manager';