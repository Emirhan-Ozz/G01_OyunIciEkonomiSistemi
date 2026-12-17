# G01 - Oyun İçi Ekonomi Sistemi

MBP 203 Veri Tabanı dersi dönem sonu projesi.

## 1. Ekip ve senaryo

| Ad Soyad | Numara |
|---|---|
| Emirhan Öz | 20252425222 |
| Semi Karakan | 20242425029 |

Senaryo: Oyun içi ekonomi sistemi (Grup 1)

## 2. Senaryonun kısa tanımı

Çok oyunculu bir rol yapma oyununun ekonomi tarafını tutan bir veritabanı. Her oyuncunun bir sınıfı, seviyesi ve altın bakiyesi var, isterse bir loncaya da üye olabiliyor. Oyuncuların sahip olduğu eşyalar envanterde tutuluyor.

Oyuncular envanterlerindeki eşyaları pazara ilan olarak koyabiliyor. İlana konan eşya envanterden düşüyor, ilan silinirse geri veriliyor. Başka bir oyuncu ilanı satın aldığında parası yetiyorsa altın alıcıdan satıcıya geçiyor, eşya alıcının envanterine ekleniyor ve satış işlem geçmişine yazılıyor. Her satıştan %18 komisyon kesiliyor, satıcıya %82 kalıyor. Bakiyesi yetmeyen oyuncu satın alma yapamıyor ve her bakiye değişikliği log tablosuna kaydediliyor.

## 3. ER diyagramı

![ER diyagramı](docs/er-diyagrami.png)

Diyagramı derste gördüğümüz Chen gösterimiyle draw.io'da çizdik. Dosyası `docs/er-diyagrami.drawio`.

- Bir sınıfta birden fazla oyuncu olabilir, her oyuncunun tek sınıfı var (1:N).
- Bir loncada birden fazla oyuncu olabilir, oyuncu loncasız da olabilir (1:N).
- Bir kategoride birden fazla eşya var (1:N).
- Oyuncular ile eşyalar arasında çoka çok ilişki var (M:N). Bunu `envanter` tablosuyla tuttuk, miktar ve edinme tarihi de bu tabloda.
- Bir oyuncu birden fazla ilan verebilir, bir ilanın tek satıcısı var (1:N).
- Bir oyuncu hem alıcı hem satıcı olarak birden fazla işlemde yer alabilir (1:N).
- Her bakiye değişikliği `bakiye_log` tablosuna yazılıyor (1:N).

## 4. Normalizasyon

Örnek olarak `islemler` tablosunu aldık.

**Başta düşündüğümüz hâli:** bir satış satırında alıcı adı, satıcı adı, eşya adı, kategori adı ve tutar hepsi birlikte duruyordu.

**1NF:** Her hücrede tek değer var. Bir işlemde birden fazla eşya virgülle yazılmıyor, her işlem satırı tek bir eşya için. Her satırın kendine ait bir anahtarı var (`islem_id`).

**2NF:** Anahtar tek sütun (`islem_id`) olduğu için kısmi bağımlılık yok. Eşya adı ve kategori sadece eşyaya bağlı olduğu için onları `esyalar` ve `kategoriler` tablolarına taşıdık, `islemler`de sadece `esya_id` kaldı.

**3NF:** Alıcının ve satıcının adı, bakiyesi, seviyesi işleme değil oyuncuya bağlı. Bunları `oyuncular` tablosunda bıraktık, `islemler`de sadece `alici_id` ve `satici_id` tutuyoruz. Böylece oyuncu adını değiştirince her işlemi tek tek güncellemek gerekmiyor.

Not: `komisyon` ve `saticiya_gecen` aslında `toplam_tutar`'dan hesaplanabiliyor. Bunları bilerek tuttuk çünkü satış anındaki tutarın kayıtlı kalmasını istedik, komisyon oranı ileride değişse bile eski işlemler bozulmasın. Bu iki sütunu trigger otomatik dolduruyor.

## 5. Stored procedure'ler

Arayüzdeki bütün sayfalar veritabanına sadece bu procedure'ler üzerinden ulaşıyor.

| Procedure | Parametre | Ne yapıyor |
|---|---|---|
| `sp_oyunculari_listele` | yok | Oyuncuları sınıf ve lonca adıyla listeler (INNER JOIN + LEFT JOIN) |
| `sp_esyalari_listele` | yok | Eşyaları kategori adıyla listeler |
| `sp_ortalama_ustu_esyalar` | yok | Fiyatı ortalamanın üstünde olan eşyaları getirir (alt sorgu) |
| `sp_aktif_ilanlar` | yok | Pazardaki aktif ilanları satıcı ve eşya adıyla listeler |
| `sp_lonca_ozet` | yok | Loncaların üye sayısı ve ortalama seviyesi (GROUP BY + HAVING) |
| `sp_oyuncu_ekle` | kullanıcı adı, e-posta, sınıf | Yeni oyuncu ekler, kullanıcı adı veya e-posta varsa uyarı verir |
| `sp_oyuncu_envanteri` | oyuncu_id | Seçilen oyuncunun eşyalarını gösterir |
| `sp_esya_satin_al` | ilan_id, alici_id | Satın alma işlemi (TRANSACTION). Bakiye yetmezse ROLLBACK yapıp "Yetersiz bakiye" der, yeterse parayı aktarır, eşyayı envantere ekler, ilanı kapatır ve COMMIT eder |
| `sp_ilan_ekle` | satıcı, eşya, miktar, fiyat | Pazara yeni ilan ekler |
| `sp_ilan_fiyat_guncelle` | ilan_id, fiyat | İlanın fiyatını değiştirir |
| `sp_ilan_sil` | ilan_id | İlanı siler, eşyayı trigger geri verir |
| `sp_islem_gecmisi` | oyuncu_id | Oyuncunun alım satım geçmişini gösterir |

## 6. Trigger'lar

| Trigger | Ne zaman çalışıyor | Ne yapıyor |
|---|---|---|
| `trg_ilan_kontrol` | `pazar_ilanlari` BEFORE INSERT | Satıcının envanterinde ilana konan kadar eşya yoksa `SIGNAL` ile ilanı engeller |
| `trg_ilan_eklendi` | `pazar_ilanlari` AFTER INSERT | İlana konan miktarı satıcının envanterinden düşer, miktar 0 olursa satırı siler |
| `trg_ilan_silindi` | `pazar_ilanlari` AFTER DELETE | Silinen ilan hâlâ aktifse eşyayı satıcının envanterine geri ekler |
| `trg_bakiye_kontrol` | `oyuncular` BEFORE UPDATE | Yeni bakiye 0'ın altına düşüyorsa `SIGNAL` ile "Yetersiz bakiye" hatası verir |
| `trg_bakiye_log` | `oyuncular` AFTER UPDATE | Bakiye değiştiyse eski ve yeni bakiyeyi `bakiye_log` tablosuna yazar |
| `trg_islem_komisyon` | `islemler` BEFORE INSERT | Komisyonu toplam tutarın %18'i, satıcıya geçen tutarı %82'si olarak hesaplar |

`SIGNAL` derste görmediğimiz tek komut. Sadece iki trigger'da işlemi durdurup hata mesajı vermek için kullandık.

Satın alma procedure'ü bakiyeyi kendisi de kontrol ediyor, `trg_bakiye_kontrol` ikinci bir güvenlik olarak duruyor. Procedure `islemler` tablosuna komisyonsuz kayıt atıyor, komisyonu `trg_islem_komisyon` dolduruyor.

## 7. View ve index'ler

**View'lar**

| View | İçeriği |
|---|---|
| `v_oyuncu_profil` | Oyuncu bilgileri, sınıf adı ve lonca adıyla birlikte (loncası olmayan oyuncular da görünüyor) |
| `v_aktif_pazar` | Sadece aktif ilanlar, satıcının kullanıcı adı ve eşya adıyla birlikte |

**Index'ler**

| Index | Tablo ve sütun | Neden |
|---|---|---|
| `idx_ilan_durum` | `pazar_ilanlari (durum)` | Pazar sayfası ilanları hep `durum = 'aktif'` diye süzüyor |
| `idx_islem_tarih` | `islemler (islem_tarihi)` | İşlem geçmişi tarihe göre sıralanıyor |

Index eklemeden önce ve sonra phpMyAdmin'de `EXPLAIN` çalıştırdık.

`EXPLAIN SELECT * FROM pazar_ilanlari WHERE durum = 'aktif';`

| Index'ten önce | Index'ten sonra |
|---|---|
| ![](docs/ekran-goruntuleri/explain-ilan-durum-once.png) | ![](docs/ekran-goruntuleri/explain-ilan-durum-sonra.png) |

Önce `type` ALL ve `rows` 10, yani bütün tablo okunuyordu. Index'ten sonra `type` ref, `key` idx_ilan_durum ve `rows` 4 oldu, sadece aktif ilanlar okunuyor.

`EXPLAIN SELECT islem_id, islem_tarihi FROM islemler ORDER BY islem_tarihi DESC;`

| Index'ten önce | Index'ten sonra |
|---|---|
| ![](docs/ekran-goruntuleri/explain-islem-tarih-once.png) | ![](docs/ekran-goruntuleri/explain-islem-tarih-sonra.png) |

Önce sıralama için `Using filesort` yapılıyordu. Index'ten sonra `key` idx_islem_tarih ve `Using index` oldu, sıralama index'ten okunuyor.

## 8. Kurulum

1. MAMP'i (ya da XAMPP'i) açıp Apache ve MySQL'i başlatın.
2. phpMyAdmin'de daha önce `oyun_ekonomi` veritabanı varsa silin.
3. phpMyAdmin > İçe aktar ile `database` klasöründeki dosyaları bu sırayla çalıştırın:
   1. `01_schema.sql` (veritabanı ve tablolar)
   2. `02_data.sql` (örnek veriler)
   3. `03_procedures.sql`
   4. `04_triggers.sql`
   5. `05_views_indexes.sql`
   6. `06_users.sql` (arayüzün kullandığı `oyun_app` kullanıcısı)
4. `app` klasörünü MAMP'in `htdocs` klasörüne kopyalayın.
5. Tarayıcıda `http://localhost/app/` adresini açın.

Arayüz veritabanına `db.php` içindeki `oyun_app` kullanıcısıyla bağlanıyor. Bu kullanıcının sadece procedure çalıştırma (`EXECUTE`) yetkisi var, sayfalar da sadece `CALL sp_...` kullanıyor.

## 9. Ekran görüntüleri

**Ana sayfa**

![Ana sayfa](docs/ekran-goruntuleri/ana-sayfa.png)

**Oyuncular:** oyuncu listesi ve yeni oyuncu ekleme formu

![Oyuncular](docs/ekran-goruntuleri/oyuncular.png)

**Eşyalar:** bütün eşyalar ve fiyatı ortalamanın üstünde olanlar

![Eşyalar](docs/ekran-goruntuleri/esyalar.png)

**Envanter:** seçilen oyuncunun eşyaları

![Envanter](docs/ekran-goruntuleri/envanter.png)

**Pazar:** aktif ilanlar ve satın al butonu

![Pazar](docs/ekran-goruntuleri/pazar.png)

**İlan ekle:** yeni ilan, fiyat güncelleme ve ilan silme

![İlan ekle](docs/ekran-goruntuleri/ilan-ekle.png)

**Loncalar:** en az 2 üyesi olan loncaların özeti

![Loncalar](docs/ekran-goruntuleri/loncalar.png)

**İşlemler:** seçilen oyuncunun alım satım geçmişi

![İşlemler](docs/ekran-goruntuleri/islemler.png)

## 10. Kullanılan yapay zekâ araçları

Hoca yapay zekâ kullanımına belli yerlerde izin verdiği için projede **Claude Opus 5.5** (Anthropic)'dan destek aldık. Nerede destek aldığımızı aşağıya yazdık.

| Nerede | Ne için kullandık |
|---|---|
| Planlama | Görevleri ikimiz arasında günlere bölmek ve dersteki konulara göre hangi yapıyı nerede kullanacağımızı çıkarmak için kullandık. |
| ER diyagramı | Kullanmadık, diyagramı draw.io'da kendimiz çizdik. |
| SQL | Kullanmadık, SQL kodlarını kendimiz yazdık. |
| Örnek veriler | Örnek veri üretmesi için yardım aldık. |
| Arayüz | PHP sayfalarının iskeletini ve tema (CSS) tasarımını hazırlamakta kullandık. |
| README | Bölümlerin ilk iskeletini oluşturttuk, sonra projede ilerleme kaydettikçe güncelledik. |
| Git | Projemiz bittikten sonra GitHub repomuzda bir eksik/hata olup olmadığını kontrol ettirdik. |


