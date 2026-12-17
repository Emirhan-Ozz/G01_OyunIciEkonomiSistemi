<?php
include "db.php";
include "ust.php";
?>

<h2>🛡️ Loncalar</h2>

<h3>En az 2 üyesi olan loncalar</h3>
<?php
$loncalar = prosedur_cagir("CALL sp_lonca_ozet()");
tablo_yaz($loncalar);
?>

</div>
</body>
</html>
