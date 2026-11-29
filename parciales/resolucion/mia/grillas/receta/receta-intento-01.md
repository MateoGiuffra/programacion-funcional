# Recetas - Intento 1 (2026-11-28)

Archivo corregido: `receta/receta-01.hs` (antes `receta.hs`). Las líneas citadas son las de ese día.
Letras estimadas, no oficiales. Escala: `B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`

```
╔═══════════╦══════════════════════════════════╦═══════════════════════════╦═══════════════════════════╦══════════════════════════════════╦═════════════╗
║           ║                1                 ║             2             ║             3             ║                4                 ║      5      ║
║           ║  a   │  b   │  c   │  d   │  e   ║  PL  │  CB  │  CI  │  LE  ║  ET  │  ED  │  PT  │  PD  ║  a   │  b   │  c   │  d   │  e   ║  a   │  b   ║
╠═══════════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╣
║ Intento 1 ║  B   │  B   │ R--  │  B   │R--/R-║ R-/R │  B   │  R-  │  —   ║  B   │  B   │  B   │  B   ║  B   │ R--  │ R--  │  B   │  R-  ║R--/R-│R--/R-║
╚═══════════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╝
```

## Marcas

| Casillero | Letra | Marca | Evidencia |
|---|---|---|---|
| 1a | B | OK | caso igual visto |
| 1b | B | OK | caso igual visto |
| 1c | R-- | Da mal. Devuelve `ss` en vez de `[n]` (L36). Vacía todo si `l ≠ 0` (L37-39) | criterio mío |
| 1d | B | OK | criterio mío |
| 1e | R-- a R- | No tipa: liga `fs` y usa `f` (L58-59). Evalúa la condición sobre la receta ya resuelta | caso igual visto |
| 2 · planteo | R- a R | Tipo de `r` en la extensionalidad (L68): "No lo pondría acá". `Sea` sin `n :: Int` (L74). Se pierde `para todo n` desde L69. `n` es factor y nombre (L76). Falta `)` (L77) | parecido |
| 2 · caso base | B | OK. La sección `(*n)` queda sin nombrar | parecido |
| 2 · casos inductivos | R- | Incompleto: `Mezcla` bien, falta `Sustituto` | parecido |
| 2 · lema | — | Falta lema (`saboresDe` y `escalarPorciones`) | caso igual visto |
| 3 · estructural, tipo | B | OK | caso igual visto |
| 3 · estructural, definición | B | OK | caso igual visto |
| 3 · primitiva, tipo | B | OK | caso igual visto |
| 3 · primitiva, definición | B | OK | caso igual visto |
| 4a | B | OK, `recRec` justificado | caso igual visto |
| 4b | R-- | No tipa: `const Sustituto`, `const Mezcla`, `const Montaje` no pasan `k` | caso igual visto |
| 4c | R-- | Arrastra error del 1c. Usa `rs1` dos veces (L179) | caso igual visto |
| 4d | B | OK | caso igual visto |
| 4e | R- | Arrastra error del 1e | caso igual visto |
| 5a | R-- a R- | No tipa: `foldr` con los argumentos al revés (base antes que la función) y sin pasarle la lista, `case` sin `of`, dos `then` sin `else` | parecido |
| 5b | R-- a R- | No tipa: `case` sin `of`, `rs1 && rs2` sin `xs`. Al revés. No usa `listaDeCompras` ni suma repetidos | parecido |

**Zona B:** 10 de 20. **En `—`:** 1.

**Revisado 2026-11-29:** planteo de `R/R+` a `R-/R`. Antes no conté los tipos en la extensionalidad (L68) ni el `Sea` sin `n` (L74).

## Lo que más baja
1. Demo: falta el caso `Sustituto` y su lema.
2. 1c: se paga en 1c y en 4c.
3. No tipa en 4b, 5a y 5b.
