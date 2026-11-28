<?php
/*
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @author jose.inestroza@unah.edu.hn
  @version v1.0.0
  @date 24/11/26
 */

$fixJson = fn($text) => str_replace("'", "\"", $text);

$consultarProlog = fn($meta, $keys) =>
    $fixJson(
        shell_exec(
            sprintf(
                "LC_ALL=C.UTF-8 swipl -s \"%s\" -g \"%s\" -t halt | python3 \"%s\" \"%s\"",
                __DIR__ . "/../../data-model/baseConocimientos.pl",
                $meta,
                __DIR__ . "/../python/procesar.py",
                $keys
            )
        )
    ) ?? "[]";

return [
    "consultarProlog" => $consultarProlog
];
