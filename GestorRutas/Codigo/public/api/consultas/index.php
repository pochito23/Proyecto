<?php
/*
 @author jcoreaa@unah.hn 20231003748
  @author https://www.php.net/manual/en/reserved.variables.get.php

@version v1.0.0
@date 24/11/26
*/
header("Content-Type: application/json; charset=utf-8");
$servicio = require __DIR__ . "/../../../service/php/consultar.php";

$tipo = $_GET["tipo"] ?? "";
$id = (int)($_GET["id"] ?? 0);

$consultas = [
    "guia" => ["forall((turistas_de_guia($id,T),turista(T,N,_,_)),format('~w,~w~id',[T,N]))", "id,nombre"],
    "turista" => ["forall((destinos_de_turista($id,D),destino(D,N,_,_,_)),format('~w,~w~id',[D,N]))", "id,nombre"],
    "relacionados" => ["forall((setof(R,destinos_relacionados($id,R),L),member(R,L),destino(R,N,_,_,_)),format('~w,~w~id',[R,N]))", "id,nombre"],
    "frecuencia" => ["forall((frecuencia_destino(D,F),destino(D,N,_,_,_)),format('~w,~w,~w~id',[D,N,F]))", "id,nombre,visitas"],
];

if (!isset($consultas[$tipo])) {
    echo '{"status": false, "comment": "Tipo de consulta invalido"}';
} else {
    echo '{"status": true, "data": ' . $servicio["consultarProlog"]($consultas[$tipo][0], $consultas[$tipo][1]) . '}';
    }
