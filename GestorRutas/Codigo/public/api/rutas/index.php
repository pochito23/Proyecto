<?php
/*
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @author https://www.php.net/manual/en/reserved.variables.get.php

  @version v1.0.0
  @date 24/11/26
 */
header("Content-Type: application/json; charset=utf-8");
$servicio = require __DIR__ . "/../../../service/php/consultar.php";

$id = (int)($_GET["id"] ?? 0);

$meta = "forall(ruta_alternativa($id,R,V,T),(findall(Nm,(member(D,R),destino(D,Nm,_,_,_)),Ns),atomic_list_concat(Ns,' > ',S),format('~w,~w,~w,~w~id',[$id,S,V,T])))";

$resultado = $servicio["consultarProlog"]($meta, "ruta,recorrido,variedad,minutos");

if ($id < 1 || $id > 4) {
    echo '{"status": false, "comment": "solo tenemos cuatro rutas disponibles"}';
} else if (trim($resultado) == "[]") {
    echo '{"status": false, "comment": "No hay ruta posible"}';
} else {
    echo '{"status": true, "data": ' . $resultado . '}';
}
