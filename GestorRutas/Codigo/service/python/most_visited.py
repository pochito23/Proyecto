"""
@author jcoreaa@unah.hn 20231003748
@author acxel.canales@unah.hn 20241000716
@author janior.barahona@unah.hn 20221003748
@version v1.0.0
@date 27/11/26
"""
import sys
import json

keys = ["turista", "destino"]

read_data = lambda: [
    item.strip().split(",")
    for item in sys.stdin.read().strip().split("\n")
    if item.strip() != "" and len(item.strip().split(",")) >= len(keys)
]
contar = lambda filas: {
    destino: sum(1 for fila in filas if fila[1] == destino)
    for destino in dict.fromkeys(fila[1] for fila in filas)
}
ranking = lambda conteo: sorted(
    [{"destino": destino, "visitas": visitas} for destino, visitas in conteo.items()],
    key=lambda item: -item["visitas"]
)
mas_visitados = lambda lista: [item for item in lista if item["visitas"] == lista[0]["visitas"]]
resultado = lambda filas: (
    {"ok": False, "error": "Datos vacios"}
    if len(filas) == 0
    else {"ok": True, "mas_visitados": mas_visitados(ranking(contar(filas))), "ranking": ranking(contar(filas))}
)

print(json.dumps(resultado(read_data()), ensure_ascii=False))
