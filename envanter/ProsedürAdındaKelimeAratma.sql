USE [VeritabaniAdiniz];
SELECT s.name AS SchemaName,
       p.name AS ProcName,
       p.create_date,
       p.modify_date
FROM sys.procedures p
     JOIN sys.schemas s ON s.schema_id = p.schema_id
WHERE p.name LIKE '%sp_dealer_%' COLLATE Turkish_CI_AS
ORDER BY p.name;