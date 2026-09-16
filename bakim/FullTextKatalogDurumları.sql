USE [VeritabaniAdiniz];
SELECT DB_NAME () AS DatabaseName,
       c.name AS CatalogName,
       OBJECT_NAME (i.object_id) AS TableName,
       i.is_enabled,
       i.has_crawl_completed,
       i.change_tracking_state,
       i.crawl_type
FROM sys.fulltext_indexes i
     JOIN sys.fulltext_catalogs c ON i.fulltext_catalog_id = c.fulltext_catalog_id
WHERE i.is_enabled = 1
ORDER BY i.has_crawl_completed ASC;