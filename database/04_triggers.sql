USE oyun_ekonomi;

DELIMITER $$

CREATE TRIGGER trg_ilan_kontrol
BEFORE INSERT ON pazar_ilanlari
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT * FROM envanter WHERE oyuncu_id = NEW.satici_id AND esya_id = NEW.esya_id AND miktar >= NEW.miktar) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Envanterde yeterli esya yok';
    END IF;
END $$

CREATE TRIGGER trg_ilan_eklendi
AFTER INSERT ON pazar_ilanlari
FOR EACH ROW
BEGIN
    UPDATE envanter SET miktar = miktar - NEW.miktar
    WHERE oyuncu_id = NEW.satici_id AND esya_id = NEW.esya_id;

    DELETE FROM envanter
    WHERE oyuncu_id = NEW.satici_id AND esya_id = NEW.esya_id AND miktar = 0;
END $$

CREATE TRIGGER trg_ilan_silindi
AFTER DELETE ON pazar_ilanlari
FOR EACH ROW
BEGIN
    IF OLD.durum = 'aktif' THEN
        IF EXISTS (SELECT * FROM envanter WHERE oyuncu_id = OLD.satici_id AND esya_id = OLD.esya_id) THEN
            UPDATE envanter SET miktar = miktar + OLD.miktar
            WHERE oyuncu_id = OLD.satici_id AND esya_id = OLD.esya_id;
        ELSE
            INSERT INTO envanter (oyuncu_id, esya_id, miktar)
            VALUES (OLD.satici_id, OLD.esya_id, OLD.miktar);
        END IF;
    END IF;
END $$

CREATE TRIGGER trg_bakiye_kontrol
BEFORE UPDATE ON oyuncular
FOR EACH ROW
BEGIN
    IF NEW.bakiye < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Yetersiz bakiye';
    END IF;
END $$

CREATE TRIGGER trg_bakiye_log
AFTER UPDATE ON oyuncular
FOR EACH ROW
BEGIN
    IF NEW.bakiye <> OLD.bakiye THEN
        INSERT INTO bakiye_log (oyuncu_id, eski_bakiye, yeni_bakiye)
        VALUES (NEW.oyuncu_id, OLD.bakiye, NEW.bakiye);
    END IF;
END $$

CREATE TRIGGER trg_islem_komisyon
BEFORE INSERT ON islemler
FOR EACH ROW
BEGIN
    SET NEW.komisyon = ROUND(NEW.toplam_tutar * 0.18, 2);
    SET NEW.saticiya_gecen = NEW.toplam_tutar - NEW.komisyon;
END $$

DELIMITER ;
