CREATE USER IF NOT EXISTS 'oyun_app'@'localhost' IDENTIFIED BY 'oyun123';

GRANT EXECUTE ON oyun_ekonomi.* TO 'oyun_app'@'localhost';
GRANT SELECT ON oyun_ekonomi.v_oyuncu_profil TO 'oyun_app'@'localhost';
GRANT SELECT ON oyun_ekonomi.v_aktif_pazar TO 'oyun_app'@'localhost';

FLUSH PRIVILEGES;
