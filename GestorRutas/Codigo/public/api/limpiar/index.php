<?php
/*
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @author https://www.w3schools.com/php/php_date.asp
  @author https://www.php.net/manual/en/function.file-get-contents.php
  @author https://www.php.net/manual/en/function.file-put-contents.php
  @version v0.1.0
  @date 24/11/26
 */


$PATH = __DIR__ . "/../../../";
header("Content-Type: application/json; charset=utf-8");

$modelo = $PATH . "data-model/baseConocimientos.pl";
$nombreRespaldo = "CDM_" . date("YmdHis") . ".pl";
$respaldo = $PATH . "data-model/respaldos/" . $nombreRespaldo;

$contenido = file_get_contents($modelo);

if ($contenido === false || trim($contenido) === "") {
    echo '{"status": false, "comment": "El modelo de datos ya esta vacio"}';
} else {
    $guardado = file_put_contents($respaldo, $contenido);
    $vaciado = $guardado === false ? false : file_put_contents($modelo, "");
    echo json_encode([
        "status" => $vaciado !== false,
        "respaldo" => $nombreRespaldo
    ]);
}
