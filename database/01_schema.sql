SET NAMES utf8mb4;

DROP DATABASE IF EXISTS oyun_ekonomi;
CREATE DATABASE oyun_ekonomi CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci;
USE oyun_ekonomi;

CREATE TABLE siniflar (
    sinif_id   INT AUTO_INCREMENT PRIMARY KEY,
    sinif_adi  VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

CREATE TABLE loncalar (
    lonca_id        INT AUTO_INCREMENT PRIMARY KEY,
    lonca_adi       VARCHAR(50) NOT NULL UNIQUE,
    min_seviye      INT NOT NULL DEFAULT 1,
    kurulus_tarihi  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

CREATE TABLE kategoriler (
    kategori_id   INT AUTO_INCREMENT PRIMARY KEY,
    kategori_adi  VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

CREATE TABLE oyuncular (
    oyuncu_id      INT AUTO_INCREMENT PRIMARY KEY,
    kullanici_adi  VARCHAR(50)  NOT NULL UNIQUE,
    eposta         VARCHAR(100) NOT NULL UNIQUE,
    sinif_id       INT NOT NULL,
    lonca_id       INT NULL,
    seviye         INT NOT NULL DEFAULT 1,
    bakiye         DECIMAL(12,2) NOT NULL DEFAULT 100.00,
    durum          VARCHAR(10) NOT NULL DEFAULT 'aktif',
    kayit_tarihi   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sinif_id) REFERENCES siniflar(sinif_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (lonca_id) REFERENCES loncalar(lonca_id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

CREATE TABLE esyalar (
    esya_id         INT AUTO_INCREMENT PRIMARY KEY,
    esya_adi        VARCHAR(100) NOT NULL UNIQUE,
    kategori_id     INT NOT NULL,
    nadirlik        VARCHAR(20) NOT NULL DEFAULT 'Yaygın',
    taban_fiyat     DECIMAL(12,2) NOT NULL,
    gerekli_seviye  INT NOT NULL DEFAULT 1,
    FOREIGN KEY (kategori_id) REFERENCES kategoriler(kategori_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

CREATE TABLE envanter (
    oyuncu_id      INT NOT NULL,
    esya_id        INT NOT NULL,
    miktar         INT NOT NULL DEFAULT 1,
    edinme_tarihi  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (oyuncu_id, esya_id),
    FOREIGN KEY (oyuncu_id) REFERENCES oyuncular(oyuncu_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (esya_id) REFERENCES esyalar(esya_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

CREATE TABLE pazar_ilanlari (
    ilan_id      INT AUTO_INCREMENT PRIMARY KEY,
    satici_id    INT NOT NULL,
    esya_id      INT NOT NULL,
    miktar       INT NOT NULL DEFAULT 1,
    birim_fiyat  DECIMAL(12,2) NOT NULL,
    durum        VARCHAR(10) NOT NULL DEFAULT 'aktif',
    ilan_tarihi  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (satici_id) REFERENCES oyuncular(oyuncu_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (esya_id) REFERENCES esyalar(esya_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

CREATE TABLE islemler (
    islem_id        INT AUTO_INCREMENT PRIMARY KEY,
    ilan_id         INT NULL,
    alici_id        INT NULL,
    satici_id       INT NULL,
    esya_id         INT NOT NULL,
    miktar          INT NOT NULL,
    toplam_tutar    DECIMAL(12,2) NOT NULL,
    komisyon        DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    saticiya_gecen  DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    islem_tarihi    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ilan_id) REFERENCES pazar_ilanlari(ilan_id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (alici_id) REFERENCES oyuncular(oyuncu_id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (satici_id) REFERENCES oyuncular(oyuncu_id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (esya_id) REFERENCES esyalar(esya_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

CREATE TABLE bakiye_log (
    log_id       INT AUTO_INCREMENT PRIMARY KEY,
    oyuncu_id    INT NOT NULL,
    eski_bakiye  DECIMAL(12,2) NOT NULL,
    yeni_bakiye  DECIMAL(12,2) NOT NULL,
    tarih        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (oyuncu_id) REFERENCES oyuncular(oyuncu_id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
