<?php
mysqli_report(MYSQLI_REPORT_OFF);

$baglanti = mysqli_connect("localhost", "oyun_app", "oyun123", "oyun_ekonomi");

if (!$baglanti) {
    die("Veritabanına bağlanılamadı: " . mysqli_connect_error());
}

mysqli_set_charset($baglanti, "utf8mb4");

function prosedur_cagir($sql)
{
    global $baglanti;
    $satirlar = array();
    $sonuc = mysqli_query($baglanti, $sql);

    if (!$sonuc) {
        $satirlar[] = array("mesaj" => mysqli_error($baglanti));
        return $satirlar;
    }

    if ($sonuc !== true) {
        while ($satir = mysqli_fetch_assoc($sonuc)) {
            $satirlar[] = $satir;
        }
        mysqli_free_result($sonuc);
    }

    while (mysqli_more_results($baglanti)) {
        mysqli_next_result($baglanti);
    }

    return $satirlar;
}

$basliklar = array(
    "oyuncu_id" => "No",
    "esya_id" => "No",
    "ilan_id" => "İlan",
    "islem_id" => "İşlem",
    "kullanici_adi" => "Oyuncu",
    "sinif_adi" => "Sınıf",
    "lonca_adi" => "Lonca",
    "seviye" => "Seviye",
    "bakiye" => "Bakiye",
    "durum" => "Durum",
    "esya_adi" => "Eşya",
    "kategori_adi" => "Kategori",
    "nadirlik" => "Nadirlik",
    "taban_fiyat" => "Fiyat",
    "miktar" => "Miktar",
    "edinme_tarihi" => "Edinme Tarihi",
    "satici" => "Satıcı",
    "alici" => "Alıcı",
    "birim_fiyat" => "Birim Fiyat",
    "toplam_fiyat" => "Toplam",
    "toplam_tutar" => "Tutar",
    "komisyon" => "Komisyon",
    "saticiya_gecen" => "Satıcıya Geçen",
    "islem_turu" => "Tür",
    "islem_tarihi" => "Tarih",
    "ilan_tarihi" => "Tarih",
    "uye_sayisi" => "Üye Sayısı",
    "ortalama_seviye" => "Ort. Seviye",
    "toplam_bakiye" => "Toplam Bakiye"
);

$sinif_ikonlari = array(
    "Savaşçı" => "⚔️",
    "Büyücü" => "🔮",
    "Okçu" => "🏹",
    "Şifacı" => "🌿",
    "Suikastçı" => "🗡️",
    "Paladin" => "🛡️",
    "Druid" => "🍃",
    "Nekromant" => "💀",
    "Barbar" => "🪓",
    "Ozan" => "🎻"
);

$altin_sutunlari = array("bakiye", "taban_fiyat", "birim_fiyat", "toplam_fiyat", "toplam_tutar", "komisyon", "saticiya_gecen", "toplam_bakiye");

function nadirlik_yaz($nadirlik)
{
    $sinif = "yaygin";
    if ($nadirlik == "Nadir") $sinif = "nadir";
    if ($nadirlik == "Destansı") $sinif = "destansi";
    if ($nadirlik == "Efsanevi") $sinif = "efsanevi";
    return "<span class='nadirlik $sinif'>" . htmlspecialchars($nadirlik) . "</span>";
}

function altin_yaz($tutar)
{
    return "<span class='altin'>" . number_format((float) $tutar, 2, ",", ".") . " 💰</span>";
}

function mesaj_turu($mesaj)
{
    $iyi_kelimeler = array("eklendi", "başarılı", "güncellendi", "silindi");
    foreach ($iyi_kelimeler as $kelime) {
        if (strpos($mesaj, $kelime) !== false) {
            return "basarili";
        }
    }
    return "hata";
}

function tablo_yaz($satirlar)
{
    global $basliklar, $sinif_ikonlari, $altin_sutunlari;

    if (count($satirlar) == 0) {
        echo "<p class='bos'>Burada henüz bir şey yok.</p>";
        return;
    }

    echo "<table><tr>";
    foreach (array_keys($satirlar[0]) as $sutun) {
        $baslik = isset($basliklar[$sutun]) ? $basliklar[$sutun] : $sutun;
        echo "<th>" . htmlspecialchars($baslik) . "</th>";
    }
    echo "</tr>";

    foreach ($satirlar as $satir) {
        echo "<tr>";
        foreach ($satir as $sutun => $deger) {
            if ($sutun == "nadirlik") {
                echo "<td>" . nadirlik_yaz($deger) . "</td>";
            } elseif (in_array($sutun, $altin_sutunlari)) {
                echo "<td>" . altin_yaz($deger) . "</td>";
            } elseif ($sutun == "sinif_adi" && isset($sinif_ikonlari[$deger])) {
                echo "<td>" . $sinif_ikonlari[$deger] . " " . htmlspecialchars($deger) . "</td>";
            } elseif ($deger === null) {
                echo "<td class='soluk'>-</td>";
            } else {
                echo "<td>" . htmlspecialchars((string) $deger) . "</td>";
            }
        }
        echo "</tr>";
    }
    echo "</table>";
}
?>
