USE [VeritabaniAdiniz];
SELECT COUNT (*)
FROM sys.tables
WHERE type_desc = 'USER_TABLE';