# Fiesta - Intento 2 (2026-11-29)

Parcial de práctica `parciales/generados/006-fiesta-de-15-parcial.md` (el 1d ya es `primerTemaDe`). El ej. 2 no está hecho.
Archivo corregido: `fiesta/fiesta-01.hs` (el mismo archivo del intento 1, ampliado). Las líneas citadas son las de ese archivo.
Letras estimadas, no oficiales. Escala: `B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`

```
╔═══════════╦══════════════════════════════════╦═══════════════════════════╦═══════════════════════════╦══════════════════════════════════╦═════════════╗
║           ║                1                 ║             2             ║             3             ║                4                 ║      5      ║
║           ║  a   │  b   │  c   │  d   │  e   ║  PL  │  CB  │  CI  │  LE  ║  ET  │  ED  │  PT  │  PD  ║  a   │  b   │  c   │  d   │  e   ║  a   │  b   ║
╠═══════════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╣
║ Intento 2 ║  B   │  B   │  B   │  B   │  B   ║  —   │  —   │  —   │  —   ║  B   │  B   │  B   │  B   ║ R/R+ │  B   │ R-/R │R+/B--│  R+  ║R--/R-│ R--  ║
╚═══════════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╝
```

Probado con `runghc`: el archivo entero **no compila** (errores en el ej. 4 y el ej. 5). Ej. 1 y 3 sobre una copia sin 4 y 5: pasan todos los ejemplos del enunciado. Ej. 4 y 5 sobre una copia con los arreglos mínimos de tipo, para ver qué da la lógica.

## Marcas

| Casillero | Letra | Marca | Evidencia |
|---|---|---|---|
| 1a-1e | B | OK. Todos los ejemplos del enunciado coinciden | caso igual visto |
| 2 (PL, CB, CI, LE) | — | Sin hacer | caso igual visto |
| 3 (ET, ED, PT, PD) | B | OK. Tipos y definiciones correctos; `recFiesta` da igual que `duracion` sobre 7 fiestas | caso igual visto |
| 4a | R/R+ | **No tipa** (L102): el lambda de `Tanda` quedó dentro de la condición del `if` (`fg (generos f) (\f1 ...)`), así que `recFiesta` recibe 3 argumentos. Con el lambda en su lugar, da igual que `duracion` | parecido |
| 4b | B | OK | caso igual visto |
| 4c | R-/R | **No tipa:** `foldRec` no existe (L113, el esquema es `foldFiesta`) y `Tema (ft n g m)` aplica `ft` a 3 argumentos. Arreglado, da igual que `remixar` | parecido |
| 4d | R+/B-- | **No tipa:** `foldRec` no existe (L118). Lógica bien: con `foldFiesta` da igual que `primerTemaDe` en 42 casos | parecido |
| 4e | R+ | **No tipa** (L128): `Tanda rs ++ rs`. Arreglado (`Tanda rs rs`), da igual que `grabar` | parecido |
| 5a | R--/R- | **No tipa** (L142-143): `n` no está definida (es `n1`). Arreglado, **da mal**: falta ordenar por cantidad. `vecesQueSuena fiesta` da `[("Cumbia del Sol",2),("Muchacha",1),("Tusa",3),("Vals",1)]`, se esperaba `[("Tusa",3),("Cumbia del Sol",2),("Muchacha",1),("Vals",1)]` | parecido |
| 5b | R-- | **No tipa** (L159): `masEscuchado rs` con `rs` par. Arreglado, **da mal**: `null me` (L154) sobre un par siempre es `False`, y `temaDeLaNoche (Brindis 5)` explota (`foldr1: empty list`) en vez de `Nothing`. En empate se queda con el último: `Tanda (Tema "B" "x" 1) (Tema "A" "x" 1)` da `Just "B"`, se esperaba `Just "A"` | parecido |

**Zona B:** 10 de 20 (11 si 4d es `B--`). **En `—`:** 4 (todo el ej. 2).

**Contra D (Recetas, aprobado con 8):** por debajo en 2 (los 4 casilleros), 4a, 4c, 4d, 4e y 5a. Igual en 5b. La cantidad en zona B (10) es la de A, B y C (desaprobados).

## Lo que más baja
1. **Ej. 2 sin hacer:** 4 casilleros en `—`.
2. **Ej. 4 no tipa en 4 de 5** (L102, L113, L118, L128). La lógica está bien en las 5: son errores de escritura.
3. **Ej. 5 no tipa y da mal:** falta el orden por cantidad (5a) y `null` sobre un par no detecta la lista vacía (5b, L154).
