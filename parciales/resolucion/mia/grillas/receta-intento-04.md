# Recetas - Intento 4 (2026-11-29)

Archivo corregido: `receta/receta-04.hs`. Las líneas citadas son las de ese día.
Letras estimadas, no oficiales. Escala: `B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`

```
╔═══════════╦══════════════════════════════════╦═══════════════════════════╦═══════════════════════════╦══════════════════════════════════╦═════════════╗
║           ║                1                 ║             2             ║             3             ║                4                 ║      5      ║
║           ║  a   │  b   │  c   │  d   │  e   ║  PL  │  CB  │  CI  │  LE  ║  ET  │  ED  │  PT  │  PD  ║  a   │  b   │  c   │  d   │  e   ║  a   │  b   ║
╠═══════════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╣
║ Intento 4 ║  B   │  B   │ R+/R │  B   │  B   ║  B   │  B   │  R-  │  —   ║  B   │  B   │  B   │  B   ║  B   │  B   │R--/R-│  B   │  B   ║  R-  │  B   ║
╚═══════════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╝
```

Antes de la tabla: el archivo **no carga** en `runghc` (`Multiple declarations`: `pesoTotal`, `escalarPorciones`, `ingredientesDelNivel`, `preMezclar` y `resolverSustitutos` están definidas en el ej. 1 (L19-58) y de nuevo en el ej. 4 (L101-119)). Las letras son por casillero, probadas sobre una copia con solo los cambios mínimos para que corra.

## Marcas

| Casillero | Letra | Marca | Evidencia |
|---|---|---|---|
| 1a | B | OK. Salidas `15`, `30` (escalar 2) | caso igual visto |
| 1b | B | OK. Escalar 2 da `30` | caso igual visto |
| 1c | R+/R | No compila: `o` no existe (L36). Con `0` en su lugar la lógica da bien: nivel 0 `["a"]`, `Mezcla a b` nivel 1 `["a","b"]`, nivel 2 `[]`. Mejora respecto de 03 (ahí devolvía sabores) | caso igual visto (coma de más, R+) |
| 1d | B | OK. `I("a + b",15,["x","y"])` | caso igual visto |
| 1e | B | OK. `Sustituto` elige `r1` o `r2` según `saboresDe r1` | criterio mío |
| 2 · planteo | B | Igual que 03. `Sea` con tipos, `para todo` en todas las líneas, paréntesis bien. Sin `PROP:`/`DEM:` (no grave) | parecido |
| 2 · caso base | B | Igual que 03. LI y LD cerrados. Falta `)` en L100 | parecido |
| 2 · casos inductivos | R- | Igual que 03. `Mezcla` bien (L113-129). `Sustituto` salteado (L131-148): el enunciado lo pide. `Montaje` solo planteado, como corresponde | parecido |
| 2 · lema | — | Sin lema. El caso `Sustituto` necesita el de `saboresDe` con `escalarPorciones` | caso igual visto |
| 3 (los cuatro) | B | Compilan. Tipos correctos, con `([Sabor] -> Bool)` completo | caso igual visto |
| 4a | B | OK. Mismas salidas que 1a | caso igual visto |
| 4b | B | OK. Mismas salidas que 1b | caso igual visto |
| 4c | R-- a R- | Arrastra error. L179: `esCeroEn l ss` devuelve sabores en vez de nombres, y el nivel 0 está invertido. `Mezcla a b`, nivel 1: da `[]`, esperado `["a","b"]`. Nivel -1: da `["x","y"]` | caso igual visto |
| 4d | B | OK. Mismas salidas que 1d | caso igual visto |
| 4e | B | OK. Mismas salidas que 1e | caso igual visto |
| 5a | R- | No tipa: L204 `(comprimir xs) ++ rs` (tupla con lista). Falta `import Data.List` (`sortBy`, `groupBy`, L199-201). Corregido respecto de 03: composición en L194 y `(++)` en L196 | parecido |
| 5b | B | OK. `True` si alcanza (con `>=`), `False` si falta cantidad o falta el ingrediente. Usa `listaDeCompras` | parecido |

**Zona B:** 15 de 20. **En `—`:** 1.

## Lo que más baja
1. **5a no tipa** (L204). Entrada: `listaDeCompras (Mezcla (Ingrediente "a" 10 ["x"]) (Ingrediente "b" 5 ["y"]))`. Esperado: `[("a",10),("b",5)]`. Obtenido: error de tipo, `(Nombre, Gramos)` donde se esperaba `[(Nombre, Gramos)]`. Además falta el `import`.
2. **4c da mal** (L179). Entrada: `ingredientesDelNivel 1` sobre `Mezcla a b`. Esperado: `["a","b"]`. Obtenido: `[]`. Con nivel -1 da `["x","y"]` (sabores, no nombres).
3. **Demo: sin caso `Sustituto` ni lema** (L131-148 comentado, sin lema). Esperado: caso `Sustituto` desarrollado (con su HI y TI) y el lema de `saboresDe` con `escalarPorciones`. Obtenido: `R-` en casos inductivos y `—` en lema.
