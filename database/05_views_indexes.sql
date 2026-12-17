USE oyun_ekonomi;

CREATE VIEW v_oyuncu_profil AS
SELECT oyuncular.oyuncu_id, oyuncular.kullanici_adi, siniflar.sinif_adi, loncalar.lonca_adi,
       oyuncular.seviye, oyuncular.bakiye, oyuncular.durum
FROM oyuncular
INNER JOIN siniflar ON oyuncular.sinif_id = siniflar.sinif_id
LEFT JOIN loncalar ON oyuncular.lonca_id = loncalar.lonca_id;

CREATE VIEW v_aktif_pazar AS
SELECT pazar_ilanlari.ilan_id, oyuncular.kullanici_adi AS satici, esyalar.esya_adi,
       pazar_ilanlari.miktar, pazar_ilanlari.birim_fiyat, pazar_ilanlari.ilan_tarihi
FROM pazar_ilanlari
INNER JOIN oyuncular ON pazar_ilanlari.satici_id = oyuncular.oyuncu_id
INNER JOIN esyalar ON pazar_ilanlari.esya_id = esyalar.esya_id
WHERE pazar_ilanlari.durum = 'aktif';

CREATE INDEX idx_ilan_durum ON pazar_ilanlari (durum);

CREATE INDEX idx_islem_tarih ON islemler (islem_tarihi);
