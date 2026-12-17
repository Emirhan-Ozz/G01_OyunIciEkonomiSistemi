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

## 7. View ve index'ler

## 8. Kurulum

## 9. Ekran görüntüleri

## 10. Kullanılan yapay zekâ araçları
