# Recetas - Intento 2 (2026-11-29)

Archivo corregido: `receta/receta-02.hs`. Las líneas citadas son las de ese día.
Letras estimadas, no oficiales. Escala: `B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`

```
╔═══════════╦══════════════════════════════════╦═══════════════════════════╦═══════════════════════════╦══════════════════════════════════╦═════════════╗
║           ║                1                 ║             2             ║             3             ║                4                 ║      5      ║
║           ║  a   │  b   │  c   │  d   │  e   ║  PL  │  CB  │  CI  │  LE  ║  ET  │  ED  │  PT  │  PD  ║  a   │  b   │  c   │  d   │  e   ║  a   │  b   ║
╠═══════════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╣
║ Intento 2 ║  B   │  B   │ R--  │  B   │  B   ║ R/R+ │ B-/B │  R-  │  —   ║  B   │  B   │  B   │  B   ║  B   │  B   │R--/R-│  B   │  B   ║R--/R-│ R-/R ║
╚═══════════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╝
```

## Marcas

| Casillero | Letra | Marca | Evidencia |
|---|---|---|---|
| 1a | B | OK | caso igual visto |
| 1b | B | OK | caso igual visto |
| 1c | R-- | Da mal, igual que en el intento 1. Devuelve `ss` en vez de `[n]` (L36). Vacía todo si `l ≠ 0` (L37-39): `ingredientesDelNivel 1 (Mezcla a b)` da `[]` | criterio mío |
| 1d | B | OK | criterio mío |
| 1e | B | OK. Ahora tipa y evalúa la condición sobre la original sin resolver, igual que `pesoTotal` | caso igual visto |
| 2 · planteo | R a R+ | Se pierde `para todo n` en L73 y L75. `n` es factor y nombre en L78; L79 usa `no`. Faltan dos `)` en L79. Ya no hay tipos en la extensionalidad y el `Sea` está completo | parecido |
| 2 · caso base | B- a B | Pasos justificados, con conmutatividad. Falta un `)` en L100 | parecido |
| 2 · casos inductivos | R- | Incompleto: `Mezcla` bien, `Sustituto` salteado (L131) | parecido |
| 2 · lema | — | Falta lema | caso igual visto |
| 3 · estructural, tipo | B | OK | caso igual visto |
| 3 · estructural, definición | B | OK | caso igual visto |
| 3 · primitiva, tipo | B | OK | caso igual visto |
| 3 · primitiva, definición | B | OK | caso igual visto |
| 4a | B | OK | caso igual visto |
| 4b | B | OK, pasa `k` a los hijos. Mismo resultado que 1b | caso igual visto |
| 4c | R-- a R- | Arrastra error del 1c. El `rs1` repetido ya está corregido | caso igual visto |
| 4d | B | OK | caso igual visto |
| 4e | B | OK con `recRec`. Mismo resultado que 1e | caso igual visto |
| 5a | R-- a R- | No tipa: a los dos `foldr` les falta la lista (L200-202, L205-207). Con la lista agregada, da mal: `Mezcla azucar azucar` da `[("azucar",20),("azucar",10)]` | parecido |
| 5b | R- a R | Al revés: recorre la despensa y busca en la lista de compras (L211-213). Despensa con sal de más da `False`; si falta un ingrediente en la despensa da `True`. Ya usa `listaDeCompras` y compara bien `g >= v` | parecido |

**Zona B:** 13 de 20. **En `—`:** 1.

## Lo que más baja
1. Demo: falta el caso `Sustituto` y su lema (CI y LE).
2. 1c: se paga en 1c y en 4c.
3. 5a no tipa.
