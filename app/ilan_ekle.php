<?php
include "db.php";
include "ust.php";

$mesaj = "";

if (isset($_POST["islem"])) {
    if ($_POST["islem"] == "ekle") {
        $satici_id = (int) $_POST["satici_id"];
        $esya_id = (int) $_POST["esya_id"];
        $miktar = (int) $_POST["miktar"];
        $fiyat = (float) $_POST["fiyat"];
        $sonuc = prosedur_cagir("CALL sp_ilan_ekle($satici_id, $esya_id, $miktar, $fiyat)");
    } elseif ($_POST["islem"] == "fiyat") {
        $ilan_id = (int) $_POST["ilan_id"];
        $fiyat = (float) $_POST["fiyat"];
        $sonuc = prosedur_cagir("CALL sp_ilan_fiyat_guncelle($ilan_id, $fiyat)");
    } else {
        $ilan_id = (int) $_POST["ilan_id"];
        $sonuc = prosedur_cagir("CALL sp_ilan_sil($ilan_id)");
    }
    $mesaj = $sonuc[0]["mesaj"];
}

$oyuncular = prosedur_cagir("CALL sp_oyunculari_listele()");
$esyalar = prosedur_cagir("CALL sp_esyalari_listele()");
$ilanlar = prosedur_cagir("CALL sp_aktif_ilanlar()");
?>

<h2>📜 İlan İşlemleri</h2>

<?php if ($mesaj != "") { ?>
    <p class="mesaj <?php echo mesaj_turu($mesaj); ?>"><?php echo htmlspecialchars($mesaj); ?></p>
<?php } ?>

<form method="post">
    <h3>Yeni ilan ver</h3>
    <input type="hidden" name="islem" value="ekle">
    Satıcı:<br>
    <select name="satici_id">
        <?php foreach ($oyuncular as $oyuncu) { ?>
            <option value="<?php echo $oyuncu["oyuncu_id"]; ?>"><?php echo htmlspecialchars($oyuncu["kullanici_adi"]); ?></option>
        <?php } ?>
    </select><br>
    Eşya:<br>
    <select name="esya_id">
        <?php foreach ($esyalar as $esya) { ?>
            <option value="<?php echo $esya["esya_id"]; ?>"><?php echo htmlspecialchars($esya["esya_adi"]); ?></option>
        <?php } ?>
    </select><br>
    Miktar:<br>
    <input type="number" name="miktar" min="1" value="1" required><br>
    Birim fiyat:<br>
    <input type="number" name="fiyat" min="0.01" step="0.01" required><br>
    <button type="submit">İlan ver</button>
</form>

<form method="post">
    <h3>İlan fiyatını güncelle</h3>
    <input type="hidden" name="islem" value="fiyat">
    İlan:<br>
    <select name="ilan_id">
        <?php foreach ($ilanlar as $ilan) { ?>
            <option value="<?php echo $ilan["ilan_id"]; ?>"><?php echo $ilan["ilan_id"] . " - " . htmlspecialchars($ilan["esya_adi"]) . " (" . htmlspecialchars($ilan["satici"]) . ", " . $ilan["birim_fiyat"] . ")"; ?></option>
        <?php } ?>
    </select><br>
    Yeni birim fiyat:<br>
    <input type="number" name="fiyat" min="0.01" step="0.01" required><br>
    <button type="submit">Güncelle</button>
</form>

<form method="post">
    <h3>İlanı sil</h3>
    <input type="hidden" name="islem" value="sil">
    İlan:<br>
    <select name="ilan_id">
        <?php foreach ($ilanlar as $ilan) { ?>
            <option value="<?php echo $ilan["ilan_id"]; ?>"><?php echo $ilan["ilan_id"] . " - " . htmlspecialchars($ilan["esya_adi"]) . " (" . htmlspecialchars($ilan["satici"]) . ")"; ?></option>
        <?php } ?>
    </select><br>
    <button type="submit">Sil</button>
</form>

</div>
</body>
</html>
