<?php
/*
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @version v1.0.0
  @date 24/11/26
 */
header("Content-Type: application/json; charset=utf-8");
$est = require __DIR__ . "/../../../service/php/estadisticas.php";

echo '{"status": true, '
    . '"totales": ' . $est["getTotales"]() . ', '
    . '"ocupacion": ' . $est["getOcupacion"]() . ', '
    . '"perfiles": ' . $est["getPerfiles"]() . ', '
    . '"tipos": ' . $est["getTipos"]() . ', '
    . '"tiempos": ' . $est["getTiempos"]()
    . '}';
