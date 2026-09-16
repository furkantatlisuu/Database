USE [VeritabaniAdiniz];
GO
/****** Object:  StoredProcedure [dbo].[SP_ELedger_GetLedgerPaging]    Script Date: 7.01.2023 09:39:26 ******/
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
ALTER PROCEDURE [dbo].[SP_ELedger_GetLedgerPaging]
    @TaxNumber AS VARCHAR(11),
    @Year AS VARCHAR(4),
    @Period AS VARCHAR(100),
    @PageSize AS INT,
    @Page AS INT
AS
BEGIN

    IF (ISNULL(@Period, '') = '')
    BEGIN
        SET @Period = '01,02,03,04,05,06,07,08,09,10,11,12';
    END;

    SELECT COUNT(*)
    FROM
    (
        SELECT TaxNumber,
               Period,
               Year,
               PartNumber,
               FileType,
               ELedgerFile
        FROM dbo.ELedger
    ) AS tbl
    PIVOT
    (
        MAX(ELedgerFile)
        FOR FileType IN ([Y], [YB], [K], [KB], [GKB], [GYB], [DR])
    ) AS PT
    WHERE PT.TaxNumber = @TaxNumber
          AND Period IN
              (
                  SELECT * FROM STRING_SPLIT(@Period, ',')
              )
          AND PT.Year = @Year;


    SELECT L.TaxNumber,
           L.Year,
           L.Period,
           ELedger.PartNumber,
           ELedger.DR,
           ELedger.Y,
           ELedger.K,
           ELedger.KB,
           ELedger.GKB,
           ELedger.GYB,
           ELedger.YB,
           SUM(L.Size) / 1048576 AS Size,
           ELedger.UUID
    FROM
    (
        SELECT TaxNumber,
               Period,
               Year,
               PartNumber,
               PT.Y,
               PT.YB,
               PT.K,
               PT.KB,
               PT.GKB,
               PT.GYB,
               PT.DR,
               PT.UUID
        FROM
        (
            SELECT TaxNumber,
                   Period,
                   Year,
                   PartNumber,
                   FileType,
                   ELedgerFile
            FROM dbo.ELedger
        ) AS tbl
        PIVOT
        (
            MAX(ELedgerFile)
            FOR FileType IN ([Y], [YB], [K], [KB], [GKB], [GYB], [DR], [UUID])
        ) AS PT
        WHERE PT.TaxNumber = @TaxNumber
              AND Period IN
                  (
                      SELECT * FROM STRING_SPLIT(@Period, ',')
                  )
              AND PT.Year = @Year
        GROUP BY TaxNumber,
                 Period,
                 Year,
                 PartNumber,
                 PT.Y,
                 PT.YB,
                 PT.K,
                 PT.KB,
                 PT.GKB,
                 PT.GYB,
                 PT.DR,
                 PT.UUID
    ) AS ELedger
        LEFT JOIN dbo.ELedger AS L
            ON L.TaxNumber = ELedger.TaxNumber
               AND L.Period = ELedger.Period
               AND L.PartNumber = ELedger.PartNumber
    WHERE L.TaxNumber = @TaxNumber
          AND L.Year = @Year
    GROUP BY L.Period,
             L.Year,
             L.TaxNumber,
             ELedger.DR,
             ELedger.Y,
             ELedger.K,
             ELedger.KB,
             ELedger.GKB,
             ELedger.GYB,
             ELedger.YB,
             ELedger.PartNumber,
             ELedger.UUID
    ORDER BY L.TaxNumber DESC OFFSET @PageSize * (@Page - 1) ROWS FETCH NEXT @PageSize ROWS ONLY;
END;