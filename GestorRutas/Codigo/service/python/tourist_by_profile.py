"""
@author jcoreaa@unah.hn 20231003748
@author acxel.canales@unah.hn 20241000716
@author janior.barahona@unah.hn 20221003748
@version v1.0.0
@date 27/11/26
"""
import sys
import json

keys = ["turista", "perfil"]

read_data = lambda: [
    item.strip().split(",")
    for item in sys.stdin.read().strip().split("\n")
    if item.strip() != "" and len(item.strip().split(",")) >= len(keys)
]
contar = lambda filas: {
    perfil: sum(1 for fila in filas if fila[1] == perfil)
    for perfil in dict.fromkeys(fila[1] for fila in filas)
}
porcentajes = lambda conteo: [
    {"perfil": perfil, "turistas": turistas, "porcentaje": round(turistas * 100 / sum(conteo.values()), 1)}
    for perfil, turistas in conteo.items()
]
resultado = lambda filas: (
    {"ok": False, "error": "Datos vacios"}
    if len(filas) == 0
    else {"ok": True, "porcentajes_perfil": porcentajes(contar(filas))}
)

print(json.dumps(resultado(read_data()), ensure_ascii=False))
