CREATE USER IF NOT EXISTS 'oyun_app'@'localhost' IDENTIFIED BY 'oyun123';

GRANT EXECUTE ON oyun_ekonomi.* TO 'oyun_app'@'localhost';

FLUSH PRIVILEGES;
