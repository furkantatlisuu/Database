DECLARE @LogNumber INT = 0; -- 0=current, 1=archive1, 2=archive2, ...
DECLARE @LogFileType INT = 1; -- 1=SQL Server Error Log, 2=SQL Agent Log
DECLARE @StartDate DATETIME = '2022-10-12T00:00:01';
DECLARE @EndDate DATETIME = '2022-11-07T09:00:00';

DECLARE @SearchString1 NVARCHAR(256) = N'HubUser'; -- ana arama (NULL/'' olabilir)
DECLARE @SearchString2 NVARCHAR(256) = NULL; -- ikinci arama (opsiyonel)

IF OBJECT_ID ('tempdb..#ErrorLog') IS NOT NULL
    DROP TABLE #ErrorLog;

CREATE TABLE #ErrorLog
(
    LogDate DATETIME,
    ProcessInfo NVARCHAR(64),
    [Text] NVARCHAR(MAX)
);

INSERT INTO #ErrorLog
(
    LogDate,
    ProcessInfo,
    [Text]
)
EXEC master.dbo.xp_readerrorlog @LogNumber,
                                @LogFileType,
                                @SearchString1,
                                @SearchString2,
                                @StartDate,
                                @EndDate;

SELECT LogDate,
       ProcessInfo,
       [Text]
FROM #ErrorLog
ORDER BY LogDate DESC;