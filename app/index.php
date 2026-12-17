<?php
include "db.php";
include "ust.php";
?>

<h2>Oyun İçi Ekonomi Sistemi</h2>
<p>Bu sayfada oyuncuları, eşyaları, envanterleri ve pazardaki ilanları görebilirsiniz.</p>
<p>Yukarıdaki menüden istediğiniz sayfaya geçebilirsiniz.</p>

<h3>Değerli eşyalar (ortalama fiyatın üstündekiler)</h3>
<?php
$esyalar = prosedur_cagir("CALL sp_ortalama_ustu_esyalar()");
tablo_yaz($esyalar);
?>

</div>
</body>
</html>
