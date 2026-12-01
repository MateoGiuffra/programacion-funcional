# Calibración del calificador

## Escala (orden deducido)
`B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`
`B=` en la grilla es `B--` (confirmado por el usuario). `R=` se lee igual, como `R--`.

## Evidencia cargada

| Fuente | Resoluciones | Resultado |
|---|---|---|
| 2026-c2, Recetas | A, B, C | las 3 desaprobadas. Detalle: `parciales/2026-c2/parcial-rendido-2026-11-26/06-criterio-de-correccion.md` |
| 2026-c2, Recetas | D (otra persona) | **aprobado con 8**, 18 de 20 en zona B. Grilla en el mismo archivo |
| 2026-c2, Recetas | E (otra persona) | **aprobado con 7**, 15 de 20 en zona B, ej. 5 en blanco. Resolución completa vista; grilla y marcas en el mismo archivo |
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

Hay **tres aprobados**: Recetas D (8) y E (7), e Incidente (6). Todavía no alcanza para una regla.

**Recetas (mismo parcial, mismo criterio):**

| | Zona B (de 20) | Código: ej. 1, 3 y 4 (de 14) | En `—` | Resultado |
|---|---|---|---|---|
| D | 18 | 14 | 0 | aprobado con 8 |
| E | 15 | 13 | 2 (todo el ej. 5) | aprobado con 7 |
| A, B, C | 9 a 10 | 8 a 9 | 1 a 2 | desaprobados |

- El corte está entre 11 y 15 de zona B: en ese tramo no hay datos.
- **Lo que más separa es el código** (ej. 1, 3 y 4): 13 o más contra 9 o menos.
- E aprobó con el ej. 5 en blanco, los inductivos en `R` y el lema en `R`. Dejar un ejercicio entero en `—` no desaprueba si el código está sólido.
- C tenía la demo mejor que E (inductivos `B--`, lema `R+`) y desaprobó: la demo sola no compensa el código flojo.

**Comparar por casillero (Recetas):**
- Igual o mejor que E en **cada** casillero: "muy probable que apruebe; E sacó 7 con esa grilla". Igual o mejor que D: "D sacó 8".
- Igual o peor que A, B o C en cada casillero: "muy probable que no".
- En otro caso: decir cuántas celdas de código tiene en la zona B (contra 13 de E y 9 de A) y en qué casilleros está por debajo de E, sin dar resultado.

Lo que tiene el aprobado de Incidente:
- los 4 casilleros de la demo con letra, aunque dos estaban en la zona R;
- ningún `—` en los ej. 1, 2 y 3;
- el ej. 3 casi perfecto;
- errores graves incluidos: un lema falso (`R--`) y la mitad del ej. 4 sin hacer.

**Contraejemplo:** en Recetas, una resolución tenía los 4 casilleros de la demo con letra (planteo `R+`, base `B`, inductivos `B--`, lema `R+`), 10 de 20 en zona B, y desaprobó. Tenía los ej. 1 y 4 flojos y el ej. 5 en blanco.
Son exámenes y cuatrimestres distintos: el criterio puede haber cambiado.

**Qué responder si preguntan "¿apruebo?":** decir a qué perfil se parece (aprobado o desaprobados) y qué lo acerca o aleja. Nunca "aprobás" o "no aprobás".

## Lema: escala vista
| Qué había | Letra | Fuente |
|---|---|---|
| Ausente, o reemplazado por otro lema | `—` | Recetas A, B |
| El lema que hace falta, falso y mal probado | `R--` | Incidente, aprobado |
| Enunciado correcto con sus `para todo`, explicado en palabras, sin demo: "correcto pero faltó plantear y demo" | `R` | Recetas E |
| Demostrado, con detalles faltantes (`para todo n`, `(*n)` estricta) | `R+` | Recetas C, D [?] |

Enunciar el lema correcto, aunque no se demuestre, ya saca del `—`.

## Ruido: el profe no es parejo
- **Planteo:** fallas parecidas dieron `R` (B) y `B-` (E); un planteo completo dio `B--` (D).
- **Caso base:** pasar de `(*n) g` a `n * g` sin conmutatividad dio `B-` ("Faltó conmut", A) y `B` con tilde (E).

En esos casilleros, dar rango de dos escalones (`R+/B-`). Detalle en "Ruido" de `06-criterio-de-correccion.md`.

## Marcas del profe (usar estas palabras)
"No tipa" · "Mal tipado" · "Esquema equivocado" · "¿Por qué no foldRec?" · "Arrastra error" · "¿Y si bloquea?" · "Al revés" / "Invertido" · "Falta conmut" · "Se pierde p" · "¿Y el if?" · "Falta justif" · "¿TI?" · "Falta lema" · "Podía evitarse" · "Raro pero OK" · "Incompleto" · "¿En qué orden? Son más de un paso" · "El n no varía, podría evitarse el flip" · "No era necesario, podías usar la prop. del if y f" · "Correcto pero faltó plantear y demo" · "Podrías desplegar (*n)"

## Privacidad
Las fotos no están en el repo. De otras personas no se guardan nombres.

## Referencia de Incidente
- Enunciado: `parciales/2026-c1/Programación Funcional - Parcial - Incidente en el Núcleo.pdf`.
- `parciales/resolucion/mia/incidente-en-el-nucleo.hs`: reconstruida y corregida con el profe en una reunión (según el usuario). Pasa los 11 ejemplos de 1a a 1d (probado con `runghc`). **No usarla como patrón sin revisar:**
  - `rutasAServ`, `intensidadRestante'` y `pasos'` dan `Non-exhaustive patterns in case` si bloquea la primera rama de un `Switch` (falta la rama `Nothing`). `rutasAServ'` tiene el mismo `case` incompleto.
  - Demo: fija `i` y después usa la HI con `i + p`; el caso `Servidor` deja una cadena sin terminar y mezcla `n` con `p`.
