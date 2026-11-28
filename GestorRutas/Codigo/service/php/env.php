<?php
/*
  @author jose.inestroza@unah.edu.hn
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @version v1.0.0
  @date 26/11/26
 */

$env = fn($path = ".env") => array_reduce(
    file($path, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES),
    function ($carry, $line) {
        $parts = explode("=", $line, 2);
        if ($line[0] != "#" && count($parts) === 2) {
            $carry[trim($parts[0])] = trim($parts[1]);
        }
        return $carry;
    },
    []
);

return ["env" => $env];