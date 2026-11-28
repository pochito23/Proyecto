<?php
/*
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @author jose.inestroza@unah.edu.hn
  @version v1.0.0
  @date 24/11/26
 */

header("Content-Type: application/json; charset=utf-8");
$servicio = require __DIR__ . "/../../../service/php/consultar.php";

$tablas = [
    "tipos_destino" => ["forall(tipo_destino(I,N),format('~w,~w~id',[I,N]))", "id,nombre"],
    "tipos_transporte" => ["forall(tipo_transporte(I,N),format('~w,~w~id',[I,N]))", "id,nombre"],
    "perfiles" => ["forall(perfil(I,N),format('~w,~w~id',[I,N]))", "id,nombre"],
    "guias" => ["forall(guia(I,N,L),format('~w,~w,~w~id',[I,N,L]))", "id,nombre,idioma"],
    "destinos" => ["forall(destino(I,N,T,Z,L),format('~w,~w,~w,~w,~w~id',[I,N,T,Z,L]))", "id,nombre,tipo,zona,limite"],
    "estaciones" => ["forall(estacion(I,N,Z),format('~w,~w,~w~id',[I,N,Z]))", "id,nombre,zona"],
    "lineas" => ["forall(linea(I,N,T,O,D),format('~w,~w,~w,~w,~w~id',[I,N,T,O,D]))", "id,nombre,transporte,origen,destino"],
    "salidas" => ["forall(detalle_salida_linea(H,L,N,T,D),format('~w,~w,~w,~w,~w~id',[H,L,N,T,D]))", "hora,linea,nombre,transporte,duracion"],
    "turistas" => ["forall(turista(I,N,P,G),format('~w,~w,~w,~w~id',[I,N,P,G]))", "id,nombre,perfil,guia"],
    "grupos" => ["forall(grupo(I,G,T),format('~w,~w,~w~id',[I,G,T]))", "id,guia,tamano"],
];

$bloques = array_map(
    fn($clave) => '"' . $clave . '"' . $servicio["consultarProlog"]($tablas[$clave][0] , $tablas[$clave][1]),array_keys($tablas));

echo '{"status": true, "data": {' . implode(", ", $bloques) . '}}';