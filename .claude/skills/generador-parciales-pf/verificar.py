"""Verifica un parcial generado en los dos modos de la checklist.

Uso: python verificar.py <enunciado.md> <soluciones.md> <carpeta_temporal>

- Modo stubs: todos los bloques ```haskell del enunciado, en orden, compilan (ghc -fno-code).
- Modo soluciones: primer bloque del enunciado (base) + bloques ```haskell de las soluciones
  + último bloque del enunciado (pruebas) corren con runghc, y la salida de cada print coincide
  con su comentario esperado (en la misma línea, o en la línea siguiente si empieza con --).

Las soluciones no repiten imports ni lo que ya está en la base.
La carpeta temporal tiene que estar fuera de parciales/ (por ejemplo, el scratchpad).
"""
import io
import os
import re
import subprocess
import sys


def bloques(path):
    txt = io.open(path, encoding="utf-8").read()
    return re.findall(r"```haskell\n(.*?)```", txt, re.S)


def correr(cmd, cwd):
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", cwd=cwd)
    return r.returncode, r.stdout, r.stderr


def esperados(pruebas):
    lineas = pruebas.split("\n")
    salida = []
    for i, linea in enumerate(lineas):
        s = linea.strip()
        if not s.startswith("print"):
            continue
        m = re.search(r"--\s*(.*)$", s)
        if m:
            salida.append(m.group(1).strip())
        elif i + 1 < len(lineas) and lineas[i + 1].strip().startswith("--"):
            salida.append(lineas[i + 1].strip()[2:].strip())
        else:
            salida.append(None)
    return salida


def main():
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    enunciado, soluciones, tmp = sys.argv[1], sys.argv[2], sys.argv[3]
    os.makedirs(tmp, exist_ok=True)
    nombre = os.path.basename(enunciado).split("-")[0]
    eb, sb = bloques(enunciado), bloques(soluciones)

    stubs = os.path.join(tmp, f"stubs_{nombre}.hs")
    io.open(stubs, "w", encoding="utf-8").write("\n".join(eb))
    code, _, err = correr(["ghc", "-fno-code", stubs], tmp)
    print("STUBS:", "OK" if code == 0 else "FALLA\n" + err)

    sol = os.path.join(tmp, f"sol_{nombre}.hs")
    io.open(sol, "w", encoding="utf-8").write(eb[0] + "\n" + "\n".join(sb) + "\n" + eb[-1])
    code, out, err = correr(["runghc", sol], tmp)
    if code != 0:
        print("SOLUCIONES: FALLA\n" + err)
        sys.exit(1)
    esp = esperados(eb[-1])
    obt = out.strip().split("\n")
    mal = 0
    for k, (e, o) in enumerate(zip(esp, obt)):
        if e is not None and e != o.strip():
            mal += 1
            print(f"  print #{k + 1}: esperado {e!r}\n             obtenido {o!r}")
    ok = mal == 0 and len(esp) == len(obt)
    print(f"SOLUCIONES: {len(obt)} salidas, {len(esp)} esperadas,", "OK" if ok else f"{mal} distintas")
    sys.exit(0 if ok and code == 0 else 1)


if __name__ == "__main__":
    main()
