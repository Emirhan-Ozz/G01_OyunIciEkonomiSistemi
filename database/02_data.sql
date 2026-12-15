SET NAMES utf8mb4;
USE oyun_ekonomi;

-- siniflar
INSERT INTO siniflar (sinif_id, sinif_adi) VALUES
(1, 'Savaşçı'),
(2, 'Büyücü'),
(3, 'Okçu'),
(4, 'Şifacı'),
(5, 'Suikastçı'),
(6, 'Paladin'),
(7, 'Druid'),
(8, 'Nekromant'),
(9, 'Barbar'),
(10, 'Ozan');

-- loncalar
INSERT INTO loncalar (lonca_id, lonca_adi, min_seviye, kurulus_tarihi) VALUES
(1, 'Demir Yumruk', 20, '2026-01-10 18:00:00'),
(2, 'Kızıl Kartallar', 10, '2026-02-03 20:30:00'),
(3, 'Gece Bekçileri', 20, '2026-02-21 22:15:00'),
(4, 'Orman Muhafızları', 5, '2026-03-15 17:45:00'),
(5, 'Altın Tüccarlar', 15, '2026-04-02 19:00:00'),
(6, 'Ejder Avcıları', 30, '2026-05-11 21:10:00'),
(7, 'Sessiz Gölgeler', 10, '2026-06-08 23:00:00'),
(8, 'Ay Işığı', 1, '2026-07-19 16:20:00'),
(9, 'Taş Kalesi', 25, '2026-08-27 18:40:00'),
(10, 'Rüzgar Atlıları', 8, '2026-09-30 20:05:00');

-- kategoriler
INSERT INTO kategoriler (kategori_id, kategori_adi) VALUES
(1, 'Silah'),
(2, 'Zırh'),
(3, 'Kalkan'),
(4, 'İksir'),
(5, 'Yüzük'),
(6, 'Kolye'),
(7, 'Malzeme'),
(8, 'Parşömen'),
(9, 'Binek'),
(10, 'Evcil Hayvan');

-- oyuncular (bakiye = son bakiye_log kaydindaki yeni_bakiye)
INSERT INTO oyuncular (oyuncu_id, kullanici_adi, eposta, sinif_id, lonca_id, seviye, bakiye, durum, kayit_tarihi) VALUES
(1, 'karakurt', 'karakurt@ornek.com', 1, 1, 35, 750.00, 'aktif', '2026-01-12 10:20:00'),
(2, 'aysel_buyu', 'aysel@ornek.com', 2, 1, 28, 1169.00, 'aktif', '2026-01-25 14:05:00'),
(3, 'demirpence', 'demirpence@ornek.com', 9, 2, 22, 391.00, 'aktif', '2026-02-04 09:40:00'),
(4, 'gokyay', 'gokyay@ornek.com', 3, 2, 18, 456.90, 'aktif', '2026-02-18 19:15:00'),
(5, 'sifali_el', 'sifali@ornek.com', 4, 2, 15, 185.00, 'aktif', '2026-03-02 21:30:00'),
(6, 'golgebicak', 'golgebicak@ornek.com', 5, 3, 30, 640.00, 'aktif', '2026-03-09 23:10:00'),
(7, 'kutsal_kalkan', 'kutsal@ornek.com', 6, 3, 25, 633.00, 'aktif', '2026-04-14 16:50:00'),
(8, 'yesilyaprak', 'yesilyaprak@ornek.com', 7, 4, 12, 30.00, 'aktif', '2026-05-20 12:00:00'),
(9, 'kemiksesi', 'kemiksesi@ornek.com', 8, NULL, 9, 61.40, 'aktif', '2026-07-03 18:25:00'),
(10, 'sazci_ozan', 'sazci@ornek.com', 10, NULL, 5, 100.00, 'aktif', '2026-09-11 15:35:00');

-- esyalar
INSERT INTO esyalar (esya_id, esya_adi, kategori_id, nadirlik, taban_fiyat, gerekli_seviye) VALUES
(1, 'Çelik Kılıç', 1, 'Yaygın', 50.00, 1),
(2, 'Ejder Pulu Zırh', 2, 'Efsanevi', 900.00, 30),
(3, 'Meşe Kalkan', 3, 'Yaygın', 40.00, 1),
(4, 'Büyük Can İksiri', 4, 'Yaygın', 10.00, 1),
(5, 'Ateş Yüzüğü', 5, 'Nadir', 250.00, 15),
(6, 'Bilgelik Kolyesi', 6, 'Destansı', 400.00, 20),
(7, 'Demir Cevheri', 7, 'Yaygın', 5.00, 1),
(8, 'Işınlanma Parşömeni', 8, 'Nadir', 60.00, 10),
(9, 'Savaş Atı', 9, 'Destansı', 600.00, 20),
(10, 'Kurt Yavrusu', 10, 'Nadir', 150.00, 5);

-- envanter (aktif ilandaki esyalarin kalan miktari da burada)
INSERT INTO envanter (oyuncu_id, esya_id, miktar, edinme_tarihi) VALUES
(1, 2, 1, '2026-10-05 20:10:00'),
(1, 6, 1, '2026-12-06 20:00:00'),
(2, 8, 2, '2026-12-03 09:15:00'),
(3, 7, 10, '2026-11-28 15:00:00'),
(4, 1, 1, '2026-11-20 12:00:00'),
(4, 10, 1, '2026-09-18 13:00:00'),
(6, 5, 1, '2026-11-26 18:30:00'),
(7, 3, 1, '2026-08-30 17:25:00'),
(8, 10, 1, '2026-12-09 22:10:00'),
(9, 4, 4, '2026-10-12 11:45:00');

-- pazar_ilanlari (1-6 satildi, 7-10 aktif)
INSERT INTO pazar_ilanlari (ilan_id, satici_id, esya_id, miktar, birim_fiyat, durum, ilan_tarihi) VALUES
(1, 3, 1, 1, 60.00, 'satildi', '2026-11-20 10:15:00'),
(2, 5, 4, 5, 10.00, 'satildi', '2026-11-22 14:30:00'),
(3, 1, 5, 1, 300.00, 'satildi', '2026-11-25 19:05:00'),
(4, 8, 7, 20, 5.00, 'satildi', '2026-11-28 09:40:00'),
(5, 6, 8, 2, 75.00, 'satildi', '2026-12-02 21:10:00'),
(6, 2, 6, 1, 450.00, 'satildi', '2026-12-05 16:20:00'),
(7, 7, 3, 1, 50.00, 'aktif', '2026-12-10 11:00:00'),
(8, 1, 2, 1, 1000.00, 'aktif', '2026-12-12 20:45:00'),
(9, 4, 10, 1, 180.00, 'aktif', '2026-12-13 13:30:00'),
(10, 9, 4, 3, 12.00, 'aktif', '2026-12-14 08:50:00');

-- islemler (komisyon %18, saticiya %82; 7-10 numarali islemlerin ilani sonradan silindi)
INSERT INTO islemler (islem_id, ilan_id, alici_id, satici_id, esya_id, miktar, toplam_tutar, komisyon, saticiya_gecen, islem_tarihi) VALUES
(1, 1, 4, 3, 1, 1, 60.00, 10.80, 49.20, '2026-11-20 12:00:00'),
(2, 2, 7, 5, 4, 5, 50.00, 9.00, 41.00, '2026-11-23 10:00:00'),
(3, 3, 6, 1, 5, 1, 300.00, 54.00, 246.00, '2026-11-26 18:30:00'),
(4, 4, 3, 8, 7, 20, 100.00, 18.00, 82.00, '2026-11-28 15:00:00'),
(5, 5, 2, 6, 8, 2, 150.00, 27.00, 123.00, '2026-12-03 09:15:00'),
(6, 6, 1, 2, 6, 1, 450.00, 81.00, 369.00, '2026-12-06 20:00:00'),
(7, NULL, 10, 9, 4, 2, 20.00, 3.60, 16.40, '2026-12-07 17:45:00'),
(8, NULL, 5, 4, 3, 1, 45.00, 8.10, 36.90, '2026-12-08 11:20:00'),
(9, NULL, 8, 7, 10, 1, 150.00, 27.00, 123.00, '2026-12-09 22:10:00'),
(10, NULL, 9, 3, 7, 10, 50.00, 9.00, 41.00, '2026-12-11 14:05:00');

-- bakiye_log (son 5 islemin alici ve satici kayitlari)
INSERT INTO bakiye_log (log_id, oyuncu_id, eski_bakiye, yeni_bakiye, tarih) VALUES
(1, 1, 1200.00, 750.00, '2026-12-06 20:00:00'),
(2, 2, 800.00, 1169.00, '2026-12-06 20:00:00'),
(3, 10, 120.00, 100.00, '2026-12-07 17:45:00'),
(4, 9, 95.00, 111.40, '2026-12-07 17:45:00'),
(5, 5, 230.00, 185.00, '2026-12-08 11:20:00'),
(6, 4, 420.00, 456.90, '2026-12-08 11:20:00'),
(7, 8, 180.00, 30.00, '2026-12-09 22:10:00'),
(8, 7, 510.00, 633.00, '2026-12-09 22:10:00'),
(9, 9, 111.40, 61.40, '2026-12-11 14:05:00'),
(10, 3, 350.00, 391.00, '2026-12-11 14:05:00');
