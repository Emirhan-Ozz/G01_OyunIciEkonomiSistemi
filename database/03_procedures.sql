USE oyun_ekonomi;

DROP PROCEDURE IF EXISTS sp_oyunculari_listele;
DROP PROCEDURE IF EXISTS sp_esyalari_listele;
DROP PROCEDURE IF EXISTS sp_ortalama_ustu_esyalar;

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

DELIMITER ;
