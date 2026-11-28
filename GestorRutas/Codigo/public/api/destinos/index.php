<?php
/*
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @version v1.0.0
  @date 24/11/26
 */
header("Content-Type: application/json; charset=utf-8");
$servicio = require __DIR__ . "/../../../service/php/consultar.php";

$meta = "forall(destino(I,N,T,Z,L),format('~w,~w,~w,~w,~w~id',[I,N,T,Z,L]))";

echo '{"status": true, "data": ' . $servicio["consultarProlog"]($meta, "id,nombre,tipo,zona,limite") . '}';
