# Calibración del calificador

## Escala (orden deducido)
`B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`
`B=` en la grilla es `B--` (confirmado por el usuario). `R=` se lee igual, como `R--`.

## Evidencia cargada

| Fuente | Resoluciones | Resultado |
|---|---|---|
| 2026-c2, Recetas | 3 | las 3 desaprobadas. Detalle: `parciales/2026-c2/parcial-rendido-2026-11-26/06-criterio-de-correccion.md` |
| 2026-c2, Recetas | D (otra persona) | **aprobado con 8**, 18 de 20 en zona B. Grilla en el mismo archivo |
| Cuatrimestre anterior, Incidente en el Núcleo | la del usuario | desaprobado |
| Cuatrimestre anterior, Incidente en el Núcleo | otra | **aprobado con 6** |

Leer el archivo de Recetas antes de calificar. No copiarlo acá.

## Incidente en el Núcleo: grillas

| Casillero | Desaprobado | Aprobado (6) |
|---|---|---|
| 1a | B-- | B |
| 1b | R+ | B- |
| 1c | — | R+ |
| 1d | R | R- [?] |
| 2 · planteo | — | B-- |
| 2 · caso base | — | B |
| 2 · casos inductivos | — | R+ |
| 2 · lema | — | R-- |
| 3 · estructural, tipo | B | B |
| 3 · estructural, definición | B | B |
| 3 · primitiva, tipo | B | B |
| 3 · primitiva, definición | B | B- |
| 4a | B-- | B |
| 4b | ilegible (tachado) | R- [?] |
| 4c | — | — |
| 4d | R-- | — |
| **Zona B** | 6 de 16 | 9 de 16 |
| **En `—`** | 6 | 2 |

Del aprobado no hay fotos del planteo, el caso base ni el 1c: esas letras salen solo de la grilla.

## Qué letra dejó cada error (Incidente)

| Marca del profe / situación | Celda | Letra |
|---|---|---|
| Nombre de constructor mal escrito ("Servidor!"), lógica bien | desaprobado 1a, 4a | B-- |
| "Están invertidos los caminos" y "¿Y si bloquea?" | desaprobado 1b | R+ |
| Auxiliar parcial ("¿Y si la red es Firewall o Switch?") y un caso base mal | desaprobado 1d | R |
| `rec` donde no iba ("esquema equivocado"), parámetro del lado equivocado, "NO TIPA", falta definir un auxiliar con fold | desaprobado 4d | R-- |
| Rama de más en un `case`, marcada "NO" | aprobado 1b | B- |
| Tipo de `rec` con pares `(Red, b)`: "Raro pero OK" | aprobado 3 | B o B- |
| "¿foldRed? ¿flip?" y "No tipa" | aprobado 4b | R- [?] |
| "Incompleto, falta 4)c) y 4)d)" | aprobado 4c, 4d | — |
| Pasos con "se pierde p", "¿Por qué?" | aprobado 2, inductivos | R+ |
| Lema falso y su prueba mal ("MAL", "NO", "¿y el if?", "falta justif") | aprobado 2, lema | R-- |

## Aprobado o desaprobado

Hay **dos aprobados**: Recetas D (8) e Incidente (6). Todavía no alcanza para una regla.

**Recetas (mismo parcial, mismo criterio):**

| | Zona B (de 20) | En `—` | Resultado |
|---|---|---|---|
| D | 18 | 0 | aprobado con 8 |
| A, B, C | 9 a 10 | 1 a 2 | desaprobados |

Entre 10 y 18 no hay datos: no se sabe dónde está el corte.

**Comparar por casillero contra D (Recetas):**
- Igual o mejor que D en **cada** casillero: "muy probable que apruebe; D sacó 8 con esa grilla".
- Igual o peor que A, B o C en cada casillero: "muy probable que no".
- En otro caso: decir en qué casilleros está por debajo de D, sin dar resultado.

Lo que tiene el aprobado de Incidente:
- los 4 casilleros de la demo con letra, aunque dos estaban en la zona R;
- ningún `—` en los ej. 1, 2 y 3;
- el ej. 3 casi perfecto;
- errores graves incluidos: un lema falso (`R--`) y la mitad del ej. 4 sin hacer.

**Contraejemplo:** en Recetas, una resolución tenía los 4 casilleros de la demo con letra (planteo `R+`, base `B`, inductivos `B--`, lema `R+`), 10 de 20 en zona B, y desaprobó. Tenía los ej. 1 y 4 flojos y el ej. 5 en blanco.
Son exámenes y cuatrimestres distintos: el criterio puede haber cambiado.

**Qué responder si preguntan "¿apruebo?":** decir a qué perfil se parece (aprobado o desaprobados) y qué lo acerca o aleja. Nunca "aprobás" o "no aprobás".

## Dato útil sobre el lema
- Lema **ausente**, o reemplazado por otro: `—` (Recetas).
- Lema que la demo necesita, **intentado y mal**: `R--` (Incidente, aprobado).

Intentar el lema correcto, aunque salga mal, dio letra.

## Marcas del profe (usar estas palabras)
"No tipa" · "Mal tipado" · "Esquema equivocado" · "¿Por qué no foldRec?" · "Arrastra error" · "¿Y si bloquea?" · "Al revés" / "Invertido" · "Falta conmut" · "Se pierde p" · "¿Y el if?" · "Falta justif" · "¿TI?" · "Falta lema" · "Podía evitarse" · "Raro pero OK" · "Incompleto"

## Privacidad
Las fotos no están en el repo. De otras personas no se guardan nombres.

## Referencia de Incidente
- Enunciado: `parciales/2026-c1/Programación Funcional - Parcial - Incidente en el Núcleo.pdf`.
- `parciales/resolucion/mia/incidente-en-el-nucleo.hs`: reconstruida y corregida con el profe en una reunión (según el usuario). Pasa los 11 ejemplos de 1a a 1d (probado con `runghc`). **No usarla como patrón sin revisar:**
  - `rutasAServ`, `intensidadRestante'` y `pasos'` dan `Non-exhaustive patterns in case` si bloquea la primera rama de un `Switch` (falta la rama `Nothing`). `rutasAServ'` tiene el mismo `case` incompleto.
  - Demo: fija `i` y después usa la HI con `i + p`; el caso `Servidor` deja una cadena sin terminar y mezcla `n` con `p`.
