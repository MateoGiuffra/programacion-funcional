# Fiesta - Intento 1 (2026-11-29)

Parcial de práctica `parciales/generados/006-fiesta-de-15-parcial.md`. Resolución **en progreso**: solo 1a a 1d. Lo demás figura `—` por no estar hecho todavía.
Archivo corregido: `fiesta/fiesta-01.hs`. Las líneas citadas son las de ese archivo.
Letras estimadas, no oficiales. Escala: `B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`

```
╔═══════════╦══════════════════════════════════╦═══════════════════════════╦═══════════════════════════╦══════════════════════════════════╦═════════════╗
║           ║                1                 ║             2             ║             3             ║                4                 ║      5      ║
║           ║  a   │  b   │  c   │  d   │  e   ║  PL  │  CB  │  CI  │  LE  ║  ET  │  ED  │  PT  │  PD  ║  a   │  b   │  c   │  d   │  e   ║  a   │  b   ║
╠═══════════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╣
║ Intento 1 ║  B   │  B   │  B   │R--/R-│  —   ║  —   │  —   │  —   │  —   ║  —   │  —   │  —   │  —   ║  —   │  —   │  —   │  —   │  —   ║  —   │  —   ║
╚═══════════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╝
```

Probado con `runghc`: 1a-1c sobre una copia sin el 1d (el archivo entero no compila). 1d sobre una copia con dos arreglos mínimos de tipo (`fst` en L70, `+` en L77) para ver qué da.

## Marcas

| Casillero | Letra | Marca | Evidencia |
|---|---|---|---|
| 1a | B | OK. Los 4 ejemplos dan `[7,14,30,8]` | caso igual visto |
| 1b | B | OK. Los 5 ejemplos coinciden | caso igual visto |
| 1c | B | OK. `remixar ("RMX " ++) previa`, `["RMX Vals"]` y `30` coinciden | caso igual visto |
| 1d | R--/R- | **No tipa** en dos lugares: L70 devuelve el par y se esperaba `Maybe Minutos`; L77 `ms ++ m` con `Int`. Con los tipos arreglados **da mal**: `"Tusa"` da `Just 67` (esperado `Just 10`), `"Muchacha"` da `Just 35` (esperado `Just 21`), `minutoDeInicio "Tusa" previa` da `Nothing` (esperado `Just 3`). Causas: en `Bis` (L81) `combineM (+) mA mA'` con `mA` siempre `Nothing` da `Nothing` aunque lo encuentre; en `Tanda` (L84) y `Bis` (L81) `ms + ms'` suma dos veces lo acumulado, porque `ms'` ya incluye `ms`; el `Bis` que repite no cuenta la segunda pasada | parecido |
| 1e, 2, 3, 4, 5 | — | Sin hacer (en progreso) | — |

**Zona B:** 3 de 20. **En `—`:** 16 (por estar en progreso).

## Lo que más baja
1. **1d da mal en `Tanda` y `Bis`** (L81, L84): el acumulado se suma dos veces y el `Bis` siempre devuelve `Nothing`. Esperado `Just 10` para `"Tusa"`, obtenido `Just 67`.
2. **1d no tipa** (L70 y L77).
