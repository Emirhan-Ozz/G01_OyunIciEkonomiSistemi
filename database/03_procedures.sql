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

DELIMITER ;
