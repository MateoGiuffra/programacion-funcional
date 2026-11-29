# Recetas - Intento 3 (2026-11-29)

Archivo corregido: `receta/receta-02.hs`, el mismo del intento 2. Solo cambió el 5b, después de que en el chat se aclaró qué es la despensa y qué es la receta (con pista).
Letras estimadas, no oficiales. Escala: `B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`

```
╔═══════════╦══════════════════════════════════╦═══════════════════════════╦═══════════════════════════╦══════════════════════════════════╦═════════════╗
║           ║                1                 ║             2             ║             3             ║                4                 ║      5      ║
║           ║  a   │  b   │  c   │  d   │  e   ║  PL  │  CB  │  CI  │  LE  ║  ET  │  ED  │  PT  │  PD  ║  a   │  b   │  c   │  d   │  e   ║  a   │  b   ║
╠═══════════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╬══════╪══════╪══════╪══════╪══════╬══════╪══════╣
║ Intento 3 ║  B   │  B   │ R--  │  B   │  B   ║ R/R+ │ B-/B │  R-  │  —   ║  B   │  B   │  B   │  B   ║  B   │  B   │R--/R-│  B   │  B   ║R--/R-│  B   ║
╚═══════════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╩══════╧══════╧══════╧══════╧══════╩══════╧══════╝
```

## Marcas

| Casillero | Letra | Marca | Evidencia |
|---|---|---|---|
| 5b | B | OK. Recorre la lista de compras, busca en la despensa y compara `v >= g`. Probado: sobra sal da `True`, falta harina da `False`, poca azúcar da `False`, justo da `True` | criterio mío |

El resto, igual que en `receta-intento-02.md`.

**Zona B:** 14 de 20. **En `—`:** 1.

## Lo que más baja
1. Demo: falta el caso `Sustituto` y su lema (CI y LE).
2. 1c: se paga en 1c y en 4c.
3. 5a no tipa.
