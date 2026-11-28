"""
@author jcoreaa@unah.hn 20231003748
@author acxel.canales@unah.hn 20241000716
@author janior.barahona@unah.hn 20221003748
@version v1.0.0
@date 27/11/26
"""
import sys
import json

keys = ["destino", "visitas", "limite"]

read_data = lambda: [
    item.strip().split(",")
    for item in sys.stdin.read().strip().split("\n")
    if item.strip() != "" and len(item.strip().split(",")) >= len(keys)
]
ocupacion = lambda filas: [
    {
        "destino": fila[0],
        "visitas": int(fila[1]),
        "limite": int(fila[2]),
        "porcentaje": round(int(fila[1]) * 100 / int(fila[2]), 1)
    }
    for fila in filas
]
promedio = lambda lista: round(sum(item["porcentaje"] for item in lista) / len(lista), 1)
resultado = lambda filas: (
    {"ok": False, "error": "Datos vacios"}
    if len(filas) == 0
    else {"ok": True, "ocupacion": ocupacion(filas), "promedio": promedio(ocupacion(filas))}
)

print(json.dumps(resultado(read_data()), ensure_ascii=False))
