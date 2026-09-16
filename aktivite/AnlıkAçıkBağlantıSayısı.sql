SELECT COUNT (dbid) AS ToplamBaglantiSayisi
FROM sys.sysprocesses
WHERE dbid > 0;

SELECT DB_NAME (dbid) AS Veritabani,
       COUNT (dbid) AS ToplamBaglanti,
       loginame AS Kullanici
FROM sys.sysprocesses
WHERE dbid > 0
GROUP BY dbid,
         loginame;