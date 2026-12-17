<?php
include "db.php";
include "ust.php";

$oyuncu_id = 0;
if (isset($_GET["oyuncu_id"])) {
    $oyuncu_id = (int) $_GET["oyuncu_id"];
}

$oyuncular = prosedur_cagir("CALL sp_oyunculari_listele()");
?>

<h2>🎒 Envanter</h2>

<form method="get">
    Oyuncu seç:<br>
    <select name="oyuncu_id">
        <?php foreach ($oyuncular as $oyuncu) { ?>
            <option value="<?php echo $oyuncu["oyuncu_id"]; ?>" <?php if ($oyuncu["oyuncu_id"] == $oyuncu_id) echo "selected"; ?>>
                <?php echo htmlspecialchars($oyuncu["kullanici_adi"]); ?>
            </option>
        <?php } ?>
    </select><br>
    <button type="submit">Göster</button>
</form>

<?php
if ($oyuncu_id > 0) {
    echo "<h3>Oyuncunun eşyaları</h3>";
    $esyalar = prosedur_cagir("CALL sp_oyuncu_envanteri($oyuncu_id)");
    tablo_yaz($esyalar);
}
?>

</div>
</body>
</html>
