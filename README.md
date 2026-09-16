# Database

SQL Server için biriktirdiğim, günlük işte gerçekten kullandığım sorgular.
Hepsi salt okunur teşhis sorguları (birkaç bakım script'i hariç, onlar
ayrıca işaretli) ve hiçbiri ortama özel bilgi içermiyor.

## Kullanmadan önce

Çoğu script `USE [VeritabaniAdiniz];` satırıyla başlıyor - kendi veritabanı
adınızla değiştirin. Sunucu geneli çalışan sorgularda (wait statistics,
bağlantı sayısı, hata günlüğü) buna gerek yok.

> ⚠️ **`bakim/` klasöründekiler veri/sunucu durumunu DEĞİŞTİRİR.**
> Index rebuild, istatistik güncelleme ve plan cache temizleme üretimde
> yük yaratır; önce test ortamında deneyin, yoğun saatlerde çalıştırmayın.

---

## index/ — Index analizi ve bakımı

| Script | Ne yapar |
|---|---|
| `EksikIndexBulmaSorgusu.sql` | Optimizer'ın "keşke şu index olsaydı" dediği önerileri etki puanıyla listeler |
| `IndexFragmentation.sql` | Index parçalanma oranı ve sayfa sayısı |
| `IndexBozulmaları.sql` | Bozulma/tutarsızlık kontrolü |
| `IndexBoyutları.sql` | Index'lerin diskte kapladığı yer |
| `IndexListesi.sql` | Tablolardaki index'lerin tam dökümü |
| `Kullanılmayanİndexler.sql` | Hiç okunmayan ama her yazmada güncellenen index'ler (silme adayları) |
| `IndexKullanamayanSorgular.sql` | Index'e denk gelmeyip tarama yapan sorgular |
| `KeyLookUpYapanSorgular.sql` | Key lookup maliyeti üreten sorgular (covering index adayları) |

## performans/ — Darboğaz analizi

| Script | Ne yapar |
|---|---|
| `WaitStatistics.sql` | Sunucu neyi bekliyor - darboğaz analizinin başlangıç noktası |
| `EnPahalıSorgular.sql` | Plan cache'teki en maliyetli sorgular |
| `EnFazlaKullanılanProsedürler.sql` | En sık çağrılan stored procedure'ler |
| `BufferCacheHıtRatio Oranı.sql` | Buffer cache isabet oranı |
| `CPUKullananTümTask'lar.sql` | O an CPU tüketen task'lar |
| `DatabaseOkuma-YazmaOranları.sql` | Veritabanı bazında okuma/yazma dağılımı |
| `VeritabanlarınınKapladığıRam.sql` | Hangi veritabanı buffer pool'da ne kadar yer tutuyor |

## aktivite/ — Anlık durum

| Script | Ne yapar |
|---|---|
| `AnlıkÇalışanSorgular.sql` | Şu an çalışan sorgular |
| `AnlıkAçıkBağlantıSayısı.sql` | Açık bağlantı sayısı |
| `Beklemedeki Sorgular.sql` | Bekleyen sorgular |
| `BekleyenTransactionlar.sql` | Açık kalmış transaction'lar (log'un truncate olmasını engeller) |
| `KitlenenSPİDler.sql` | Bloklanan/blocklayan oturumlar |

## bakim/ — ⚠️ Değişiklik yapan script'ler

| Script | Ne yapar |
|---|---|
| `RebuildAllIndex.sql` | Tüm index'leri yeniden oluşturur |
| `UpdateAllStatisticks.sql` | Tüm istatistikleri günceller |
| `ExecutionPlan-MemoryBufferTemizleme.sql` | Plan cache / buffer temizler |
| `FullTexIndexKontrol.sql` | Full-text index durumu |
| `FullTextKatalogDurumları.sql` | Full-text katalog durumları |

## envanter/ — Keşif ve arama

| Script | Ne yapar |
|---|---|
| `DatabaseBoyutları.sql` | Veritabanı boyutları |
| `TablolardakiKayıtSayısı.sql` | Tablo bazında kayıt sayısı |
| `VeriTabanındakiTabloSayısı.sql` | Toplam tablo sayısı |
| `VeritabanındaTabloArama.sql` | Ada göre tablo arama |
| `TablodaKolonAdıArama.sql` | Ada göre kolon arama |
| `ProsedürListesi.sql` | Stored procedure listesi |
| `ProsedürAdındaKelimeAratma.sql` | Prosedür adında kelime arama |
| `ProsedürİçindeKelimeAratma.sql` | Prosedür içeriğinde kelime arama |
| `PivotTableÖrneği.sql` | PIVOT kullanım örneği |

## guvenlik-log/ — Yetki ve günlükler

| Script | Ne yapar |
|---|---|
| `AdministratorYetkiliKullanıcılar.sql` | sysadmin yetkisi olan hesaplar |
| `LoginFailed.sql` | Başarısız giriş denemeleri |
| `ErrorLogSearch.sql` | SQL Server hata günlüğünde arama |
| `SQLServerHataListesi.sql` | Hata kodu listesi |

## alwayson/ — Always On yapılandırması

| Script | Ne yapar |
|---|---|
| `AlwaysOnRound-Robin.sql` | Okuma isteklerini replikalara round-robin dağıtma ayarı |
| `SlackNotification.sql` | Primary replika değişince bildirim gönderme örneği |

> Bu ikisindeki sunucu adları (`SQLNODE1`, `SQLNODE2`) örnektir, kendi
> replika adlarınızla değiştirin.

---

## İlgili

Bu sorguların birçoğunun canlı, sürekli çalışan hâli:
**[SqlMonitor](https://github.com/furkantatlisuu/sqlmonitor)** — .NET 8
ile yazılmış, SQL Server'ı canlı izleyen ve sağlık hükmü üreten web
uygulaması.
