USE oyun_ekonomi;

DELIMITER $$

CREATE PROCEDURE sp_oyunculari_listele()
BEGIN
    SELECT oyuncular.oyuncu_id, oyuncular.kullanici_adi, siniflar.sinif_adi, loncalar.lonca_adi, oyuncular.seviye, oyuncular.bakiye
    FROM oyuncular
    INNER JOIN siniflar ON oyuncular.sinif_id = siniflar.sinif_id
    LEFT JOIN loncalar ON oyuncular.lonca_id = loncalar.lonca_id;
END $$

CREATE PROCEDURE sp_esyalari_listele()
BEGIN
    SELECT esyalar.esya_id, esyalar.esya_adi, kategoriler.kategori_adi, esyalar.nadirlik, esyalar.taban_fiyat
    FROM esyalar
    INNER JOIN kategoriler ON esyalar.kategori_id = kategoriler.kategori_id;
END $$

CREATE PROCEDURE sp_ortalama_ustu_esyalar()
BEGIN
    SELECT esya_adi, taban_fiyat
    FROM esyalar
    WHERE taban_fiyat > (SELECT AVG(taban_fiyat) FROM esyalar);
END $$

CREATE PROCEDURE sp_oyuncu_ekle(IN p_kullanici_adi VARCHAR(50), IN p_eposta VARCHAR(100), IN p_sinif_id INT)
BEGIN
    IF EXISTS (SELECT * FROM oyuncular WHERE kullanici_adi = p_kullanici_adi OR eposta = p_eposta) THEN
        SELECT 'Bu kullanıcı adı veya e-posta zaten kayıtlı' AS mesaj;
    ELSE
        INSERT INTO oyuncular (kullanici_adi, eposta, sinif_id) VALUES (p_kullanici_adi, p_eposta, p_sinif_id);
        SELECT 'Oyuncu eklendi' AS mesaj;
    END IF;
END $$

CREATE PROCEDURE sp_oyuncu_envanteri(IN p_oyuncu_id INT)
BEGIN
    SELECT esyalar.esya_adi, kategoriler.kategori_adi, envanter.miktar, envanter.edinme_tarihi
    FROM envanter
    INNER JOIN esyalar ON envanter.esya_id = esyalar.esya_id
    INNER JOIN kategoriler ON esyalar.kategori_id = kategoriler.kategori_id
    WHERE envanter.oyuncu_id = p_oyuncu_id;
END $$

CREATE PROCEDURE sp_esya_satin_al(IN p_ilan_id INT, IN p_alici_id INT)
BEGIN
    DECLARE v_satici INT;
    DECLARE v_esya INT;
    DECLARE v_miktar INT;
    DECLARE v_tutar DECIMAL(12,2);
    DECLARE v_bakiye DECIMAL(12,2);

    SELECT satici_id, esya_id, miktar, miktar * birim_fiyat
    INTO v_satici, v_esya, v_miktar, v_tutar
    FROM pazar_ilanlari
    WHERE ilan_id = p_ilan_id AND durum = 'aktif';

    SELECT bakiye INTO v_bakiye FROM oyuncular WHERE oyuncu_id = p_alici_id;

    START TRANSACTION;

    IF v_satici IS NULL THEN
        ROLLBACK;
        SELECT 'İlan bulunamadı veya satılmış' AS mesaj;
    ELSEIF v_satici = p_alici_id THEN
        ROLLBACK;
        SELECT 'Kendi ilanını satın alamazsın' AS mesaj;
    ELSEIF v_bakiye < v_tutar THEN
        ROLLBACK;
        SELECT 'Yetersiz bakiye' AS mesaj;
    ELSE
        UPDATE oyuncular SET bakiye = bakiye - v_tutar WHERE oyuncu_id = p_alici_id;
        UPDATE oyuncular SET bakiye = bakiye + (v_tutar - ROUND(v_tutar * 0.18, 2)) WHERE oyuncu_id = v_satici;

        IF EXISTS (SELECT * FROM envanter WHERE oyuncu_id = p_alici_id AND esya_id = v_esya) THEN
            UPDATE envanter SET miktar = miktar + v_miktar WHERE oyuncu_id = p_alici_id AND esya_id = v_esya;
        ELSE
            INSERT INTO envanter (oyuncu_id, esya_id, miktar) VALUES (p_alici_id, v_esya, v_miktar);
        END IF;

        UPDATE pazar_ilanlari SET durum = 'satildi' WHERE ilan_id = p_ilan_id;

        INSERT INTO islemler (ilan_id, alici_id, satici_id, esya_id, miktar, toplam_tutar)
        VALUES (p_ilan_id, p_alici_id, v_satici, v_esya, v_miktar, v_tutar);

        COMMIT;
        SELECT 'Satın alma başarılı' AS mesaj;
    END IF;
END $$

CREATE PROCEDURE sp_aktif_ilanlar()
BEGIN
    SELECT pazar_ilanlari.ilan_id, oyuncular.kullanici_adi AS satici, esyalar.esya_adi, esyalar.nadirlik,
           pazar_ilanlari.miktar, pazar_ilanlari.birim_fiyat, pazar_ilanlari.miktar * pazar_ilanlari.birim_fiyat AS toplam_fiyat,
           pazar_ilanlari.ilan_tarihi
    FROM pazar_ilanlari
    INNER JOIN oyuncular ON pazar_ilanlari.satici_id = oyuncular.oyuncu_id
    INNER JOIN esyalar ON pazar_ilanlari.esya_id = esyalar.esya_id
    WHERE pazar_ilanlari.durum = 'aktif'
    ORDER BY pazar_ilanlari.ilan_tarihi DESC;
END $$

CREATE PROCEDURE sp_lonca_ozet()
BEGIN
    SELECT loncalar.lonca_adi, COUNT(oyuncular.oyuncu_id) AS uye_sayisi,
           ROUND(AVG(oyuncular.seviye), 1) AS ortalama_seviye, SUM(oyuncular.bakiye) AS toplam_bakiye
    FROM loncalar
    INNER JOIN oyuncular ON loncalar.lonca_id = oyuncular.lonca_id
    GROUP BY loncalar.lonca_id, loncalar.lonca_adi
    HAVING COUNT(oyuncular.oyuncu_id) >= 2
    ORDER BY uye_sayisi DESC;
END $$

CREATE PROCEDURE sp_ilan_ekle(IN p_satici_id INT, IN p_esya_id INT, IN p_miktar INT, IN p_fiyat DECIMAL(12,2))
BEGIN
    IF p_miktar <= 0 OR p_fiyat <= 0 THEN
        SELECT 'Miktar ve fiyat 0 dan büyük olmalı' AS mesaj;
    ELSEIF EXISTS (SELECT * FROM envanter WHERE oyuncu_id = p_satici_id AND esya_id = p_esya_id AND miktar >= p_miktar) THEN
        INSERT INTO pazar_ilanlari (satici_id, esya_id, miktar, birim_fiyat) VALUES (p_satici_id, p_esya_id, p_miktar, p_fiyat);
        SELECT 'İlan eklendi' AS mesaj;
    ELSE
        SELECT 'Envanterde yeterli eşya yok' AS mesaj;
    END IF;
END $$

CREATE PROCEDURE sp_ilan_fiyat_guncelle(IN p_ilan_id INT, IN p_fiyat DECIMAL(12,2))
BEGIN
    IF p_fiyat <= 0 THEN
        SELECT 'Fiyat 0 dan büyük olmalı' AS mesaj;
    ELSEIF EXISTS (SELECT * FROM pazar_ilanlari WHERE ilan_id = p_ilan_id AND durum = 'aktif') THEN
        UPDATE pazar_ilanlari SET birim_fiyat = p_fiyat WHERE ilan_id = p_ilan_id;
        SELECT 'Fiyat güncellendi' AS mesaj;
    ELSE
        SELECT 'Aktif ilan bulunamadı' AS mesaj;
    END IF;
END $$

CREATE PROCEDURE sp_ilan_sil(IN p_ilan_id INT)
BEGIN
    IF EXISTS (SELECT * FROM pazar_ilanlari WHERE ilan_id = p_ilan_id) THEN
        DELETE FROM pazar_ilanlari WHERE ilan_id = p_ilan_id;
        SELECT 'İlan silindi' AS mesaj;
    ELSE
        SELECT 'İlan bulunamadı' AS mesaj;
    END IF;
END $$

CREATE PROCEDURE sp_islem_gecmisi(IN p_oyuncu_id INT)
BEGIN
    SELECT islemler.islem_id, IF(islemler.alici_id = p_oyuncu_id, 'Alış', 'Satış') AS islem_turu,
           esyalar.esya_adi, islemler.miktar, alici.kullanici_adi AS alici, satici.kullanici_adi AS satici,
           islemler.toplam_tutar, islemler.komisyon, islemler.saticiya_gecen, islemler.islem_tarihi
    FROM islemler
    INNER JOIN esyalar ON islemler.esya_id = esyalar.esya_id
    LEFT JOIN oyuncular AS alici ON islemler.alici_id = alici.oyuncu_id
    LEFT JOIN oyuncular AS satici ON islemler.satici_id = satici.oyuncu_id
    WHERE islemler.alici_id = p_oyuncu_id OR islemler.satici_id = p_oyuncu_id
    ORDER BY islemler.islem_tarihi DESC;
END $$

DELIMITER ;
