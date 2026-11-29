# Criterio de corrección (inferido)

Sale de tres resoluciones corregidas del mismo parcial: **A** (la propia), **B** y **C**. **No es una escala oficial.**

## Límites

- El profe no pone puntos: pone **una letra por inciso** en una grilla. No se puede decir "este error vale N puntos".
- A, B y C están **desaprobadas**; D, **aprobada con 8**. Con un solo aprobado no se sabe el mínimo para aprobar.
- **D** es una cuarta resolución, **aprobada con 8**. Se vio la grilla y la hoja del planteo.
- Son solo 3, y muchas celdas tienen varios errores juntos. Solo las celdas con un error principal sirven para comparar.
- La letra a mano deja dudas: `[?]`. El orden de la escala es deducido.

**Escala:** `B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`

## Grillas

| Casillero | A | B | C | D |
|---|---|---|---|---|
| 1a | B | R | B | B |
| 1b | B | R- | B | B |
| 1c | R- | B | R-- | B |
| 1d | B- | R- | R- | B |
| 1e | R- | B- [?] | R-- | B |
| 2 · planteo | R- | R | R+ | B-- |
| 2 · caso base | B- | B- | B | B |
| 2 · casos inductivos | R- [?] | R- | B-- | B |
| 2 · lema | — | — | R+ | R+ [?] |
| 3 · estructural, tipo | B | B | B | B |
| 3 · estructural, definición | B | B- | B | B |
| 3 · primitiva, tipo | B- | R | B | B |
| 3 · primitiva, definición | B | B | B- | B |
| 4a | B | B- [?] | B- | B- |
| 4b | R-- | B | B | B |
| 4c | R-- | B | R-- | B- |
| 4d | B | R+ | R- | B |
| 4e | R- [?] | R | R-- | B-- [?] |
| 5a | R- | R- [?] | — | B-- |
| 5b | R- | — | — | R-- [?] |
| **Resultado** | Desaprobado | Desaprobado | Desaprobado | **Aprobado (8)** |

Con cerca de la mitad de las celdas en la zona B (A: 10, B: 9, C: 10, de 20) el resultado fue desaprobado. D tuvo 18 de 20 en la zona B, ningún `—`, y aprobó con 8. Entre 10 y 18 no hay datos: no se sabe dónde está el corte.

D: el lema tiene una mancha después de la `R` (se lee `R+` [?]). Sobre el 8 hay una nota anterior tachada y tapada con corrector.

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

### Compila (o se entiende) pero da mal

| Error | Celda | Letra |
|---|---|---|
| Las dos ramas invertidas en un auxiliar | B 1a | R |
| Se analizan las partes originales en vez de las ya premezcladas | C 1d | R- |
| La condición se evalúa sobre la receta ya resuelta | A 1e / C 1e | R- / R-- |
| `if` invertido y además falta `r3` | C 1c | R-- |

### Otros

| Situación | Celda | Letra |
|---|---|---|
| Error del ej. 1 repetido en el ej. 4 ("Arrastra error") | A 4e, C 4c, C 4d | R- a R-- |
| Intento del ej. 5 con errores de tipos | A 5a, A 5b, B 5a | R- |
| Solo la firma ("Incompleto") o nada | B 5b, C 5a, C 5b | — |

## Demo

| Casillero | Qué había | Letra |
|---|---|---|
| Caso base | Completo, con sección de operadores y conmutatividad (C) | B |
| Caso base | "Faltó conmut" (A) | B- |
| Caso base | Llama "beta reducción" a `(*n) g = g * n`; es sección de operadores (B) | B- |
| Planteo | Marca roja sobre el orden de los `para todo` (C) | R+ |
| Planteo | "Falta paréntesis" y tipos en los `para todo` de la extensionalidad: "El ppio de ext. no lo pondría acá" (B) | R |
| Planteo | Falta la TI de `Montaje`, falta `para todo n`, `?` sin cerrar, tipo de `r` en la extensionalidad ("siendo r una Receta cualquiera"), sin `Sea` (A) | R- |
| Planteo | Completo y en orden, sin `PROP:` ni `DEM:`. Tipos solo en el `Sea`, en palabras: "sea n un número cualquiera y r' una Receta completamente definida". Nota roja junto a `(*n) (pesoTotal r)`: "Podrías desplegar (*n)" [?] (D) | B-- |
| Inductivos | Cadena correcta, con detalles en lemas (C) | B-- |
| Inductivos | Falta el paso con el lema; `Mezcla` no tiene lado derecho (B) | R- |
| Inductivos | `pesoTotal.2` usado como suma; falta la TI de `Montaje` (A) | R- |
| Lema | `saboresDe` demostrado, sin "para todo n" y sin decir que `(*n)` es estricta (C) | R+ |
| Lema | Solo el lema del `if`; "Te falta el lema importante" (B) | — |
| Lema | Ninguno (A) | — |

## Conclusiones

1. **"No compila" contra "compila mal": no se ve una diferencia fija.** Los dos tipos fueron de la zona alta de R a `R--`. Lo que parece pesar es cuánto del inciso rompe el error. Un detalle de sintaxis dio `R+`; un esquema entero que no tipa dio `R--`.
2. **Un error del ej. 1 se paga otra vez en el ej. 4.** Revisar el ej. 1 antes de reescribirlo.
3. **Ej. 3 es el más seguro:** 11 de 12 celdas en `B` o `B-`.
4. **El lema que falta anula su casillero.** Demostrar otro lema (el del `if`) no lo reemplazó.
5. **Una justificación mal o faltante bajó un escalón** (`B` a `B-`) en el caso base.
6. **Dejar en blanco o solo la firma da `—`.** Un intento con errores dio `R-` o `R--`.
