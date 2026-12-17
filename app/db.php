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

function tablo_yaz($satirlar)
{
    if (count($satirlar) == 0) {
        echo "<p>Kayıt bulunamadı.</p>";
        return;
    }

    echo "<table><tr>";
    foreach (array_keys($satirlar[0]) as $baslik) {
        echo "<th>" . htmlspecialchars($baslik) . "</th>";
    }
    echo "</tr>";

    foreach ($satirlar as $satir) {
        echo "<tr>";
        foreach ($satir as $deger) {
            echo "<td>" . htmlspecialchars((string) $deger) . "</td>";
        }
        echo "</tr>";
    }
    echo "</table>";
}
?>
