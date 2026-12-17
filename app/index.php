<?php
include "db.php";
include "ust.php";

$oyuncular = prosedur_cagir("CALL sp_oyunculari_listele()");
$esyalar = prosedur_cagir("CALL sp_esyalari_listele()");
$ilanlar = prosedur_cagir("CALL sp_aktif_ilanlar()");
$degerli_esyalar = prosedur_cagir("CALL sp_ortalama_ustu_esyalar()");
?>

<h2>Diyara Hoş Geldin, Gezgin!</h2>
<p class="giris">Burada oyuncuların altınlarını, envanterlerindeki eşyaları ve pazardaki ilanları takip edebilirsin. Her satıştan %18 komisyon kesilir, kesenin yetmiyorsa pazarcı sana hiçbir şey satmaz.</p>

<div class="kartlar">
    <div class="kart">
        <div class="ikon">🧙</div>
        <div class="sayi"><?php echo count($oyuncular); ?></div>
        <div>Oyuncu</div>
    </div>
    <div class="kart">
        <div class="ikon">⚔️</div>
        <div class="sayi"><?php echo count($esyalar); ?></div>
        <div>Eşya</div>
    </div>
    <div class="kart">
        <div class="ikon">🏪</div>
        <div class="sayi"><?php echo count($ilanlar); ?></div>
        <div>Aktif İlan</div>
    </div>
</div>

<h3>💎 Değerli Eşyalar</h3>
<?php tablo_yaz($degerli_esyalar); ?>

</div>
</body>
</html>
