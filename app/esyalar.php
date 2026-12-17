<?php
include "db.php";
include "ust.php";
?>

<h2>⚔️ Eşyalar</h2>

<h3>Tüm eşyalar</h3>
<?php
$esyalar = prosedur_cagir("CALL sp_esyalari_listele()");
tablo_yaz($esyalar);
?>

<h3>💎 Ortalama fiyatın üstündeki eşyalar</h3>
<?php
$pahali_esyalar = prosedur_cagir("CALL sp_ortalama_ustu_esyalar()");
tablo_yaz($pahali_esyalar);
?>

</div>
</body>
</html>
