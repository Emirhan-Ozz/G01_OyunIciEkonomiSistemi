<?php
include "db.php";
include "ust.php";

$mesaj = "";

if (isset($_POST["kullanici_adi"])) {
    $kullanici_adi = mysqli_real_escape_string($baglanti, $_POST["kullanici_adi"]);
    $eposta = mysqli_real_escape_string($baglanti, $_POST["eposta"]);
    $sinif_id = (int) $_POST["sinif_id"];

    $sonuc = prosedur_cagir("CALL sp_oyuncu_ekle('$kullanici_adi', '$eposta', $sinif_id)");
    $mesaj = $sonuc[0]["mesaj"];
}
?>

<h2>🧙 Oyuncular</h2>

<?php if ($mesaj != "") { ?>
    <p class="mesaj <?php echo mesaj_turu($mesaj); ?>"><?php echo htmlspecialchars($mesaj); ?></p>
<?php } ?>

<form method="post">
    <h3>Yeni Oyuncu</h3>
    Kullanıcı adı:<br>
    <input type="text" name="kullanici_adi" required><br>
    E-posta:<br>
    <input type="email" name="eposta" required><br>
    Sınıf:<br>
    <select name="sinif_id">
        <option value="1">⚔️ Savaşçı</option>
        <option value="2">🔮 Büyücü</option>
        <option value="3">🏹 Okçu</option>
        <option value="4">🌿 Şifacı</option>
        <option value="5">🗡️ Suikastçı</option>
        <option value="6">🛡️ Paladin</option>
        <option value="7">🍃 Druid</option>
        <option value="8">💀 Nekromant</option>
        <option value="9">🪓 Barbar</option>
        <option value="10">🎻 Ozan</option>
    </select><br>
    <button type="submit">Oyuncuyu Ekle</button>
</form>

<h3>Oyuncu Listesi</h3>
<?php
$oyuncular = prosedur_cagir("CALL sp_oyunculari_listele()");
tablo_yaz($oyuncular);
?>

</div>
</body>
</html>
