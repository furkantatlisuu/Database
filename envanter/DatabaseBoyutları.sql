WITH fs
AS (SELECT database_id,
           type,
           size * 8.0 / 1024 / 1024 size
    FROM sys.master_files)
SELECT name,
       (
           SELECT SUM (size)
           FROM fs
           WHERE type = 0
                 AND fs.database_id = db.database_id
       ) +
       (
           SELECT SUM (size)
           FROM fs
           WHERE type = 1
                 AND fs.database_id = db.database_id
       ) DBSizeGB
FROM sys.databases db
WHERE
(
    SELECT SUM (size)
    FROM fs
    WHERE type = 1
          AND fs.database_id = db.database_id
)   IS NOT NULL
ORDER BY DBSizeGB DESC;