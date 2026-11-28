<?php
/*
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @version v1.0.0
  @date 24/11/26
 */
$servicio = require __DIR__ . "/consultar.php";
$consultar = $servicio["consultarProlog"];

$getTotales = fn() => $consultar(
    "aggregate_all(count,turista(_,_,_,_),T),aggregate_all(count,guia(_,_,_),G),aggregate_all(count,linea(_,_,_,_,_),L),aggregate_all(count,destino(_,_,_,_,_),D),format('~w,~w,~w,~w~id',[T,G,L,D])",
    "turistas,guias,lineas,destinos"
);

$getOcupacion = fn() => $consultar(
    "forall((destino(D,N,_,_,L),frecuencia_destino(D,F)),format('~w,~w,~w~id',[N,F,L]))",
    "destino,visitas,limite"
);

$getPerfiles = fn() => $consultar(
    "forall(perfil(P,N),(aggregate_all(count,turista(_,_,P,_),C),format('~w,~w~id',[N,C])))",
    "perfil,turistas"
);

$getTipos = fn() => $consultar(
    "forall(tipo_destino(T,N),(aggregate_all(count,destino(_,_,T,_,_),C),format('~w,~w~id',[N,C])))",
    "tipo,destinos"
);

$getTiempos = fn() => $consultar(
    "forall((member(N,[1,2,3,4]),ruta_alternativa(N,_,_,T)),format('~w,~w~id',[N,T]))",
    "ruta,minutos"
);

return [
    "getTotales" => $getTotales,
    "getOcupacion" => $getOcupacion,
    "getPerfiles" => $getPerfiles,
    "getTipos" => $getTipos,
    "getTiempos" => $getTiempos
];
