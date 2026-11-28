<?php
/*
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @author jose.inestroza@unah.edu.hn
  @author https://www.php.net/manual/en/reserved.variables.get.php
  @version v1.0.0
  @date 26/11/26
 */
$PATH = __DIR__ . "/../../../";
header("Content-Type: application/json; charset=utf-8");

[
    "env" => $env
] = include $PATH . "service/php/env.php";

$config = $env($PATH . ".env");
$archivo = $PATH . "preferencias.json";
$validos = ["light", "dark"];

$leerTema = fn() => $archivo !== ""
    ? (json_decode(file_get_contents($archivo), true)["theme"] ?? $config["theme"])
    : $config["theme"];

$guardarTema = fn($valor) => file_put_contents($archivo, json_encode(["theme" => $valor]));

$pedido = $_GET["valor"] ?? "";

if ($pedido !== "" && $pedido !== "light" && $pedido !== "dark") {
    echo '{"status": false, "comment": "Tema invalido"}';
} else {
    if ($pedido !== "") {
        $guardarTema($pedido);
    }
    echo json_encode(["status" => true, "theme" => $leerTema()]);
}
