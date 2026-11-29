"""Dibuja la grilla en formato parcial.

Uso: python grilla.py datos.json
datos.json:
{"grupos": [["1", ["a", "b"]], ["2", ["PL", "CB"]]],
 "filas":  [["Rendido", ["B", "R-", "R", "—"]], ["Intento 1", ["B", "B", "R", "R-"]]]}
Cada fila lleva una letra por inciso, en el orden de los grupos.
"""
import json
import sys


def dibujar(grupos, filas):
    total = sum(len(incisos) for _, incisos in grupos)
    for nombre, letras in filas:
        if len(letras) != total:
            sys.exit(f"'{nombre}' tiene {len(letras)} letras y van {total}")
    textos = [t for _, letras in filas for t in letras] + [i for _, s in grupos for i in s]
    w = max(6, max(map(len, textos)))
    etiqueta = max(len(nombre) for nombre, _ in filas)

    def borde(izq, fino, grueso, der):
        cuerpo = grueso.join(fino.join(["═" * w] * len(s)) for _, s in grupos)
        return izq + "═" * (etiqueta + 2) + grueso + cuerpo + der

    def linea(nombre, celdas):
        return f"║ {nombre.ljust(etiqueta)} ║" + "║".join(celdas) + "║"

    def agrupar(valores):
        it = iter(valores)
        return ["│".join(next(it).center(w) for _ in s) for _, s in grupos]

    salida = [
        borde("╔", "═", "╦", "╗"),
        linea("", [g.center(len(s) * (w + 1) - 1) for g, s in grupos]),
        linea("", agrupar([i for _, s in grupos for i in s])),
    ]
    for nombre, letras in filas:
        salida += [borde("╠", "╪", "╬", "╣"), linea(nombre, agrupar(letras))]
    salida.append(borde("╚", "╧", "╩", "╝"))
    return "\n".join(salida)


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    with open(sys.argv[1], encoding="utf-8") as f:
        datos = json.load(f)
    print(dibujar(datos["grupos"], datos["filas"]))
