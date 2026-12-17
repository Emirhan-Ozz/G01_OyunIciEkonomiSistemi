<?php
include "db.php";
include "ust.php";

$mesaj = "";
$alici_id = 0;

if (isset($_POST["alici_id"])) {
    $alici_id = (int) $_POST["alici_id"];
}

if (isset($_POST["ilan_id"])) {
    $ilan_id = (int) $_POST["ilan_id"];
    $sonuc = prosedur_cagir("CALL sp_esya_satin_al($ilan_id, $alici_id)");
    $mesaj = $sonuc[0]["mesaj"];
}

$oyuncular = prosedur_cagir("CALL sp_oyunculari_listele()");
$ilanlar = prosedur_cagir("CALL sp_aktif_ilanlar()");
?>

<h2>🏪 Pazar</h2>

<?php if ($mesaj != "") { ?>
    <p class="mesaj <?php echo mesaj_turu($mesaj); ?>"><?php echo htmlspecialchars($mesaj); ?></p>
<?php } ?>

<form method="post" style="width: 100%; box-sizing: border-box;">
    Satın alan oyuncu:<br>
    <select name="alici_id" style="width: 350px;">
        <?php foreach ($oyuncular as $oyuncu) { ?>
            <option value="<?php echo $oyuncu["oyuncu_id"]; ?>" <?php if ($oyuncu["oyuncu_id"] == $alici_id) echo "selected"; ?>>
                <?php echo htmlspecialchars($oyuncu["kullanici_adi"]) . " (" . $oyuncu["bakiye"] . " altın)"; ?>
            </option>
        <?php } ?>
    </select>

    <h3>Tezgâhtaki Eşyalar</h3>
    <?php if (count($ilanlar) == 0) { ?>
        <p class="bos">Pazarda aktif ilan yok.</p>
    <?php } else { ?>
        <table>
            <tr>
                <th>İlan</th>
                <th>Satıcı</th>
                <th>Eşya</th>
                <th>Nadirlik</th>
                <th>Miktar</th>
                <th>Birim Fiyat</th>
                <th>Toplam</th>
                <th>Tarih</th>
                <th></th>
            </tr>
            <?php foreach ($ilanlar as $ilan) { ?>
                <tr>
                    <td><?php echo $ilan["ilan_id"]; ?></td>
                    <td><?php echo htmlspecialchars($ilan["satici"]); ?></td>
                    <td><?php echo htmlspecialchars($ilan["esya_adi"]); ?></td>
                    <td><?php echo nadirlik_yaz($ilan["nadirlik"]); ?></td>
                    <td><?php echo $ilan["miktar"]; ?></td>
                    <td><?php echo altin_yaz($ilan["birim_fiyat"]); ?></td>
                    <td><?php echo altin_yaz($ilan["toplam_fiyat"]); ?></td>
                    <td><?php echo $ilan["ilan_tarihi"]; ?></td>
                    <td><button type="submit" name="ilan_id" value="<?php echo $ilan["ilan_id"]; ?>">Satın Al</button></td>
                </tr>
            <?php } ?>
        </table>
    <?php } ?>
</form>

</div>
</body>
</html>
