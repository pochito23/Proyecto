"""
@author jcoreaa@unah.hn 20231003748
@author acxel.canales@unah.hn 20241000716
@author janior.barahona@unah.hn 20221003748
@version v1.0.0
@date 27/11/26
"""
import sys
import json

keys = ["ruta", "minutos"]

read_data = lambda: [
    item.strip().split(",")
    for item in sys.stdin.read().strip().split("\n")
    if item.strip() != "" and len(item.strip().split(",")) >= len(keys)
]
rutas = lambda filas: [{"ruta": fila[0], "minutos": int(fila[1])} for fila in filas]
promedio = lambda lista: round(sum(item["minutos"] for item in lista) / len(lista), 1)
resultado = lambda filas: (
    {"ok": False, "error": "Datos vacios"}
    if len(filas) == 0
    else {"ok": True, "rutas": rutas(filas), "promedio": promedio(rutas(filas))}
)

print(json.dumps(resultado(read_data()), ensure_ascii=False))
