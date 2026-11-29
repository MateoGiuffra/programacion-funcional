# Recetas - Intento 5 (2026-11-29)

Recorrección de `receta/receta-04.hs` (cambios del usuario posteriores al intento 4). No es un intento nuevo del parcial: es la misma resolución, corregida de nuevo.
Archivo corregido: `receta/receta-04.hs` (versión del commit `9b30f11` más los cambios en L36, L179 y L204). Las líneas citadas son las de ese archivo.
Letras estimadas, no oficiales. Escala: `B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`

```
╔═══════════╦══════════════════════════════════╦═══════════════════════════╦═══════════════════════════╦══════════════════════════════════╦═════════════╗
║           ║                1                 ║             2             ║             3             ║                4                 ║      5      ║
║           ║  a   │  b   │  c   │  d   │  e   ║  PL  │  CB  │  CI  │  LE  ║  ET  │  ED  │  PT  │  PD  ║  a   │  b   │  c   │  d   │  e   ║  a   │  b   ║
╠═══════════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╣
║ Intento 5 ║  B   │  B   │  B   │  B   │  B   ║  B   │  B   │  R-  │  —   ║  B   │  B   │  B   │  B   ║  B   │  B   │  B   │  B   │  B   ║  B   │  B   ║
╚═══════════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╝
```

Criterio: los nombres repetidos entre ej. 1 y ej. 4 (`Multiple declarations`) y la falta de `import Data.List` no bajan nota (en el parcial en papel no cuentan). El resto se probó con `runghc` sobre una copia con esos dos cambios mínimos.

## Marcas

| Casillero | Letra | Marca | Evidencia |
|---|---|---|---|
| 1a | B | OK | caso igual visto |
| 1b | B | OK | caso igual visto |
| 1c | B | Corregido: `if l == 0 then [n] else []` (L36). Probado en niveles -2 a 5, con `Ingrediente` solo, `Mezcla`, `Sustituto`, `Montaje` y anidadas: 64 casos, todos coinciden con la profundidad esperada | caso igual visto |
| 1d | B | OK | caso igual visto |
| 1e | B | OK | criterio mío |
| 2 · planteo | B | Igual que 03 y 04 | parecido |
| 2 · caso base | B | Igual que 03 y 04. Falta `)` en L100 | parecido |
| 2 · casos inductivos | R- | Igual que 03 y 04. `Sustituto` salteado (L131-148); el enunciado lo pide. `Montaje` solo planteado, como corresponde | parecido |
| 2 · lema | — | Sin lema. El caso `Sustituto` necesita el de `saboresDe` con `escalarPorciones` | caso igual visto |
| 3 (los cuatro) | B | Compilan, tipos correctos | caso igual visto |
| 4a, 4b | B | OK | caso igual visto |
| 4c | B | Corregido: L179 con `if l == 0 then [n] else []`. Mismos 64 casos que 1c: coinciden con 1c en todos los niveles | caso igual visto |
| 4d, 4e | B | OK | caso igual visto |
| 5a | B | Corregido: L204 `(comprimir xs) : rs`. Suma de nombres repetidos (`a` 1 + `a` 2 da `("a",3)`), orden por nombre, incluye ambas opciones de un `Sustituto` | caso igual visto |
| 5b | B | OK: `True` si alcanza, `False` si falta cantidad o el ingrediente | parecido |

**Zona B:** 18 de 20. **En `—`:** 1.

## Lo que más baja
1. **Demo sin `Sustituto` ni lema** (L131-148 comentado, sin lema). Esperado: caso `Sustituto` desarrollado (con HI y TI) y lema de `saboresDe` con `escalarPorciones`. Obtenido: `R-` en casos inductivos y `—` en lema.

Ningún otro inciso baja.
