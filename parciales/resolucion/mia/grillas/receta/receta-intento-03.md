# Recetas - Intento 3 (2026-11-29)

Archivo corregido: `receta/receta-03.hs`. Las líneas citadas son las de ese día.
Letras estimadas, no oficiales. Escala: `B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`

```
╔═══════════╦══════════════════════════════════╦═══════════════════════════╦═══════════════════════════╦══════════════════════════════════╦═════════════╗
║           ║                1                 ║             2             ║             3             ║                4                 ║      5      ║
║           ║  a   │  b   │  c   │  d   │  e   ║  PL  │  CB  │  CI  │  LE  ║  ET  │  ED  │  PT  │  PD  ║  a   │  b   │  c   │  d   │  e   ║  a   │  b   ║
╠═══════════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╣
║ Intento 3 ║  B   │  B   │ R--  │  B   │  B   ║  B   │  B   │  R-  │  —   ║  B   │  B   │  B   │  B   ║  B   │  B   │R--/R-│  B   │  B   ║ R-/R │  B   ║
╚═══════════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╝
```

## Marcas

| Casillero | Letra | Marca | Evidencia |
|---|---|---|---|
| 1a | B | OK | caso igual visto |
| 1b | B | OK | caso igual visto |
| 1c | R-- | Da mal. Devuelve `ss` en vez de `[n]` (L36) y vacía todo si `l ≠ 0` (L37-39). Con `Mezcla a b`, niveles 0, 1 y 2: da `[]`, `[]`, `["x","y"]`; esperado `[]`, `["a","b"]`, `[]` | criterio mío |
| 1d | B | OK | criterio mío |
| 1e | B | OK | caso igual visto |
| 2 · planteo | B | Completo: `para todo` en todas las líneas, paréntesis bien, tipos solo en el `Sea`, todos los casos con HI y TI | parecido |
| 2 · caso base | B | Pasos justificados, con conmutatividad. Falta un `)` en L100 | parecido |
| 2 · casos inductivos | R- | Incompleto: `Mezcla` bien, `Sustituto` salteado (L131) | parecido |
| 2 · lema | — | Falta lema | caso igual visto |
| 3 (los cuatro) | B | OK, compilan | caso igual visto |
| 4a | B | OK | caso igual visto |
| 4b | B | OK | caso igual visto |
| 4c | R-- a R- | Arrastra error del 1c | caso igual visto |
| 4d | B | OK | caso igual visto |
| 4e | B | OK con `recRec` | caso igual visto |
| 5a | R- a R | No tipa, 3 errores: `++` sin paréntesis como argumento (L196), falta componer `juntarLDC` con el `foldRec` (L194), `comprimir xs ++ rs` con una tupla (L204). Con esos tres arreglados da bien | parecido |
| 5b | B | OK: recorre la lista de compras y busca en la despensa | parecido |

**Zona B:** 15 de 20. **En `—`:** 1.

## Lo que más baja
1. Demo: falta el caso `Sustituto` y su lema (CI y LE).
2. 1c: se paga en 1c y en 4c.
3. 5a no tipa.
