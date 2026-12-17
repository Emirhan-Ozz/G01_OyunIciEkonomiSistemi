<?php
$sayfa = basename($_SERVER["PHP_SELF"]);

$menu = array(
    "index.php" => "🏰 Ana Sayfa",
    "oyuncular.php" => "🧙 Oyuncular",
    "esyalar.php" => "⚔️ Eşyalar",
    "envanter.php" => "🎒 Envanter",
    "pazar.php" => "🏪 Pazar",
    "ilan_ekle.php" => "📜 İlan İşlemleri",
    "loncalar.php" => "🛡️ Loncalar",
    "islemler.php" => "📖 İşlemler"
);
?>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Oyun İçi Ekonomi Sistemi</title>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@600;800&family=Lora:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="stil.css">
</head>
<body>
    <div class="ust-bant">
        <div class="logo">⚜️ Altın Pazar <span>Oyun İçi Ekonomi Sistemi</span></div>
    </div>
    <div class="menu">
        <?php foreach ($menu as $dosya => $yazi) { ?>
            <a href="<?php echo $dosya; ?>" class="<?php if ($sayfa == $dosya) echo "aktif"; ?>"><?php echo $yazi; ?></a>
        <?php } ?>
    </div>
    <div class="icerik">
