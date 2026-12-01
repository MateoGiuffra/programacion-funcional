# Criterio de corrección (inferido)

Sale de cinco resoluciones corregidas del mismo parcial: **A** (la propia), **B**, **C**, **D** y **E**. **No es una escala oficial.**

## Límites

- El profe no pone puntos: pone **una letra por inciso** en una grilla. No se puede decir "este error vale N puntos".
- A, B y C están **desaprobadas**; D, **aprobada con 8**; E, **aprobada con 7**.
- De D se vio la grilla y la hoja del planteo. De E, la resolución completa (9 hojas).
- Muchas celdas tienen varios errores juntos. Solo las celdas con un error principal sirven para comparar.
- La letra a mano deja dudas: `[?]`. El orden de la escala es deducido.
- **El profe no es parejo:** la misma falla dejó letras distintas en resoluciones distintas (ver "Ruido").

**Escala:** `B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`

## Grillas

| Casillero | A | B | C | D | E |
|---|---|---|---|---|---|
| 1a | B | R | B | B | B- |
| 1b | B | R- | B | B | B |
| 1c | R- | B | R-- | B | B-- |
| 1d | B- | R- | R- | B | R+ [?] |
| 1e | R- | B- [?] | R-- | B | B |
| 2 · planteo | R- | R | R+ | B-- | B- |
| 2 · caso base | B- | B- | B | B | B |
| 2 · casos inductivos | R- [?] | R- | B-- | B | R |
| 2 · lema | — | — | R+ | R+ [?] | R |
| 3 · estructural, tipo | B | B | B | B | B |
| 3 · estructural, definición | B | B- | B | B | B |
| 3 · primitiva, tipo | B- | R | B | B | B |
| 3 · primitiva, definición | B | B | B- | B | B |
| 4a | B | B- [?] | B- | B- | B- |
| 4b | R-- | B | B | B | B- |
| 4c | R-- | B | R-- | B- | B- |
| 4d | B | R+ | R- | B | B- [?] |
| 4e | R- [?] | R | R-- | B-- [?] | B |
| 5a | R- | R- [?] | — | B-- | — |
| 5b | R- | — | — | R-- [?] | — |
| **Zona B (de 20)** | 10 | 9 | 10 | 18 | 15 |
| **En `—`** | 1 | 2 | 2 | 0 | 2 |
| **Resultado** | Desaprobado | Desaprobado | Desaprobado | **Aprobado (8)** | **Aprobado (7)** |

Con 9 o 10 de 20 en la zona B, desaprobado. Con 15, aprobado con 7; con 18, aprobado con 8. El corte está entre 11 y 15: no hay datos en ese tramo.

**Ejercicios de código (1, 3 y 4 = 14 celdas), zona B:** D 14, E 13 | A 9, B 8, C 8. Es la diferencia más limpia entre aprobados y desaprobados. E aprobó con el ej. 5 en blanco y la mitad de la demo en `R`.

D: el lema tiene una mancha después de la `R` (se lee `R+` [?]). Sobre el 8 hay una nota anterior tachada y tapada con corrector.

E: en 1d la letra se lee `R*` (`R+` [?]) y el inciso tiene todo tildado; no se encontró el motivo. En 4d la letra tiene un garabato (`B-` [?]).

Esta lectura se hizo ampliando las grillas y reemplaza la de `03-correcciones-y-nota.md` donde difieran.

## Código: qué letra dejó cada error

### No compila o no tipa

| Error | Celda | Letra |
|---|---|---|
| Coma de más y `+` para unir strings | B 4d | R+ |
| Falta un argumento en el tipo del esquema (`[Sabor] -> Bool`) | B 3 (primitiva, tipo) | R |
| Constructores sin adaptar pasados a `recRec` | B 4e | R |
| Falta el argumento `n` en todas las llamadas recursivas | B 1b | R- |
| Constructores sin adaptar dentro de `flip (foldRec ...)` | A 4b | R-- |
| A una función se le pasa un tipo que no es (`Receta` en vez de `[Sabor]`) | C 4e | R-- |
| Variable no ligada en una lambda (`\n gr ss -> Ingrediente nom gr ss`), sin marca | E 4d | B- [?] |
| Falta `c` en `Sustituto (rec1 n) (rec2 n)` dentro del fold, sin marca (el profe no lo vio) | E 4b | B- (la letra sale por el `flip`) |

### Compila (o se entiende) pero da mal

| Error | Celda | Letra |
|---|---|---|
| Las dos ramas invertidas en un auxiliar | B 1a | R |
| Se analizan las partes originales en vez de las ya premezcladas | C 1d | R- |
| La condición se evalúa sobre la receta ya resuelta | A 1e / C 1e | R- / R-- |
| `if` invertido y además falta `r3` | C 1c | R-- |

### Bien, pero con letra baja

| Situación | Celda | Letra |
|---|---|---|
| `flip (foldReceta ...)` con un `n` que no cambia: "el n no varía, podría evitarse el flip" | E 4b | B- |
| Usa `saboresDe` (dada, con recursión explícita) dentro del esquema. En 4e, con un `saboresDe'` hecho con fold, sacó `B` [deducido] | E 4a (y D 4a) | B- |
| Paréntesis de más alrededor de aplicaciones (`(rec r1) ++ (rec r2)`), con marcas encima [?] | E 1a, 1c, 4c | B- a B-- |
| Correcto y completo, todo tildado | E 1d | R+ [?] (sin explicación) |

### Otros

| Situación | Celda | Letra |
|---|---|---|
| Error del ej. 1 repetido en el ej. 4 ("Arrastra error") | A 4e, C 4c, C 4d | R- a R-- |
| Intento del ej. 5 con errores de tipos | A 5a, A 5b, B 5a | R- |
| Solo la firma ("Incompleto") o nada | B 5b, C 5a, C 5b, E 5a, E 5b | — |

## Demo

| Casillero | Qué había | Letra |
|---|---|---|
| Caso base | Completo, con sección de operadores y conmutatividad (C) | B |
| Caso base | `(*n) gr` a `n * gr` justificado solo con `(*)`, sin conmutatividad; todo tildado (E) | B |
| Caso base | "Faltó conmut" (A) | B- |
| Caso base | Llama "beta reducción" a `(*n) g = g * n`; es sección de operadores (B) | B- |
| Planteo | Falta `para todo n` (agregado en rojo), tipo en el `para todo r :: Receta`, `Sea` sin `n`, paréntesis del lado derecho [?]. Nota: "podrías desplegar (*n)" (E) | B- |
| Planteo | Completo y en orden, sin `PROP:` ni `DEM:`. Tipos solo en el `Sea`, en palabras: "sea n un número cualquiera y r' una Receta completamente definida". Nota roja junto a `(*n) (pesoTotal r)`: "Podrías desplegar (*n)" [?] (D) | B-- |
| Planteo | Marca roja sobre el orden de los `para todo` (C) | R+ |
| Planteo | "Falta paréntesis" y tipos en los `para todo` de la extensionalidad: "El ppio de ext. no lo pondría acá" (B) | R |
| Planteo | Falta la TI de `Montaje`, falta `para todo n`, `?` sin cerrar, tipo de `r` en la extensionalidad ("siendo r una Receta cualquiera"), sin `Sea` (A) | R- |
| Inductivos | Cadena correcta, con detalles en lemas (C) | B-- |
| Inductivos | `Mezcla` bien. `Sustituto`: HI.1, HI.2 y lema en un solo `=` ("¿en qué orden? esto son más de un paso"); en el LD abre casos `True`/`False` sobre la condición, sin `⊥`, marcado con X: "no era necesario, podrías haber usado la prop. del if y f" (E) | R |
| Inductivos | Falta el paso con el lema; `Mezcla` no tiene lado derecho (B) | R- |
| Inductivos | `pesoTotal.2` usado como suma; falta la TI de `Montaje` (A) | R- |
| Lema | `saboresDe` demostrado, sin "para todo n" y sin decir que `(*n)` es estricta (C) | R+ |
| Lema | Enunciado correcto, con sus `para todo`, y explicado en palabras, sin demo: "correcto pero faltó plantear y demo" (E) | R |
| Lema | Solo el lema del `if`; "Te falta el lema importante" (B) | — |
| Lema | Ninguno (A) | — |

## Ruido

La misma falla, letras distintas:

| Falla | Una resolución | Otra |
|---|---|---|
| Planteo con tipos en los `para todo` y paréntesis de menos | B: R | E: B- (además le faltaba `para todo n`) |
| Planteo completo contra planteo con faltas | D (completo): B-- | E (con faltas): B- |
| `(*n) g` a `n * g` sin conmutatividad | A: B- ("Faltó conmut") | E: B (tildado) |

En el planteo y el caso base, dar rango de dos escalones.

## Conclusiones

1. **Los ejercicios de código deciden.** Aprobados: 13 y 14 de 14 celdas de los ej. 1, 3 y 4 en la zona B. Desaprobados: 8 y 9.
2. **"No compila" contra "compila mal": no se ve una diferencia fija.** Los dos tipos fueron de la zona alta de R a `R--`. Pesa cuánto del inciso rompe el error. Un detalle de sintaxis dio `R+` o `B-`; un esquema entero que no tipa dio `R--`.
3. **Un error del ej. 1 se paga otra vez en el ej. 4.** Revisar el ej. 1 antes de reescribirlo.
4. **Ej. 3 es el más seguro:** 19 de 20 celdas en `B` o `B-`.
5. **Lema, de menor a mayor:** ausente o reemplazado por otro `—` · enunciado sin demo `R` · demostrado con detalles faltantes `R+`.
6. **Una justificación mal o faltante bajó un escalón** (`B` a `B-`) en el caso base, pero no siempre (ver "Ruido").
7. **Dejar en blanco o solo la firma da `—`.** Un intento con errores dio `R-` o `R--`. E dejó el ej. 5 entero en `—` y aprobó con 7.
8. **Estilo baja a `B-`:** `flip` innecesario, paréntesis de más [?], usar una función con recursión explícita dentro del esquema [deducido].
