# Anatomía de un parcial real (evidencia)

Fuentes, de la más pesada a la más liviana:

| Parcial | Archivo | Confianza |
|---|---|---|
| Incidente en el Núcleo (2026-c1) | `parciales/2026-c1/Programación Funcional - Parcial - Incidente en el Núcleo.pdf` | enunciado original |
| Recetas (2026-c2) | `parciales/2026-c2/parcial-rendido-2026-11-26/01-enunciado-propuesto.md` | reconstruido: tipos, letras y consignas **[seguro]**, redacción no |
| Acueductos (recu 2026-c1) | `parciales/2026-c1/recu-parcial.md` y `.hs` | reconstruido de memoria |
| Calabozos (recu 2c2025) | `parciales/viejos/Recuperatorio 2c2025_Calabozos.md` | original |
| Tipado simple (S2 2025) | `parciales/viejos/S22025.md` | original |
| Animaciones, MultiSet, Nim, ThreeT, PrefixT, Spaceship, Tortuga | `parciales/viejos/` | originales, otra época de la cátedra |

Lo generado (`parciales/generados/`, `parciales/generados/ia/`) **no es evidencia**: sirve solo para no repetir.

## 1. Esqueleto: 4 o 5 ejercicios, siempre en este orden

| | Incidente | Acueductos | Calabozos | Recetas |
|---|---|---|---|---|
| Ej. 1 recursión explícita | 4 funciones (a-d) | 5 | 5 | 5 |
| Ej. 2 demostración | sí | sí | sí | sí |
| Ej. 3 esquemas estructural **y** primitiva | sí | sí | sí | sí |
| Ej. 4 reescritura de **todas** las del ej. 1 | sí | sí | sí | sí |
| Ej. 5 listas con funciones dadas | — | — | — | sí |
| Total de ejercicios | **4** | **4** | **4** | **5** |

- Según el usuario, el más fácil (Recetas) tuvo 5 puntos y uno un poco más difícil tiene 4. "Punto" = ejercicio numerado. No se sale de esa forma.
- En el de 4, el ej. 1 es más denso: acumulador hilado, `Maybe`, tuplas, rutas. En el de 5, el ej. 1 es más mecánico y el ej. 5 agrega listas.
- Los parciales de otra época varían más (Animaciones: 6 ejercicios con uno de listas primero; Tipado: BONUS). No usarlos para fijar la cantidad.

## 2. La descripción sostiene el parcial

- Incidente: dos párrafos en tono de ciencia ficción ("Año 2036...") con los conceptos en **negrita**. Definen qué hace cada constructor con el valor que se va calculando: el servidor suma potencia, la terminal resta y corta la rama, el firewall bloquea **toda** la infiltración, el switch decide el orden y la intensidad pasa de una rama a la otra. Las consignas no repiten esas reglas: `intensidadRestante` solo dice "al completar la infiltración".
- Recetas: describe el `Sustituto` (se usa **una sola** opción: la original si sus sabores cumplen la condición). De esa frase depende `pesoTotal`, `resolverSustitutos` y la trampa de evaluar la condición sobre la opción original.
- Acueductos: una oración por constructor ("si el caudal que le llega no pasa el filtro, queda en 0") más un párrafo con el caudal de ejemplo (`el caudal de ejAc es 21`).
- Calabozos: párrafo seco, explica los dos parámetros de tipo (`g` guardias, `r` presos) y el tipo de caminos.
- Patrón: **la semántica vive en la descripción**. Los incisos dicen "que describe X" y confían en ella. Cada regla de borde (empates, orden de recorrido, qué pasa si algo falla) está en la descripción o en un ejemplo.
- Tonos distintos: crónica de ciencia ficción (Incidente), restaurante en un barco (Recetas), técnico seco (Acueductos, Calabozos, Tipado), juego (Animaciones).

## 3. El tipo de datos

| Parcial | Base | Unario | Binario | Con función adentro |
|---|---|---|---|---|
| Incidente | `Terminal Potencia` | `Servidor Potencia Red` | `Switch (Ataque -> Dir) Red Red` | `Firewall (Ataque -> Bool) Red` bloquea; `Switch` elige el orden |
| Recetas | `Ingrediente Nombre Gramos [Sabor]` | — | `Mezcla`, `Sustituto` | `Sustituto ([Sabor] -> Bool) Receta Receta` elige |
| Acueductos | `Vertiente Caudal` | `Filtro (Caudal -> Bool)` | `Confluencia` | `Filtro` anula |
| Calabozos | `Salida`, `Celda r` | `Pasillo Int` | `Bifurcacion c g c` | — (dos parámetros de tipo) |
| Tipado | `LNum`, `LText`, `Var` | `TextAritOp (String->String)` | `AritOp (Int->Int->Int)` | operaciones como datos |

- 3 a 4 constructores, aridad recursiva fija (1 o 2).
- En **los tres de 2026** hay un constructor con una función adentro. Esa función mira algo **calculado**: el ataque acumulado (Incidente), los sabores de la opción, calculados con `saboresDe` (Recetas), el caudal que llega (Acueductos).
- Relleno: Recetas tiene `Montaje Receta Receta Receta` y Acueductos `Divergencia` de 3, que repiten a `Mezcla`/`Confluencia` con un hijo más. Por eso el enunciado dice "se plantea pero no se desarrolla" o "se puede omitir". **No copiarlo** (ver regla de relleno en SKILL.md).
- Tipos auxiliares: `Dir`/`Ruta` (Incidente), `Tramo` (Acueductos), `Instr`/`Path` (Calabozos). Casi siempre para **caminos**.

## 4. Funciones dadas en la base

- `saboresDe` (Recetas): la observación que lee el predicado del `Sustituto`. La demo necesita un lema sobre ella.
- `addFst` (Incidente): auxiliar chica para combinar resultados en tuplas.
- `appDup`, `liberarMuchos`, `cantCeldas` (Calabozos): dadas para poder enunciar la propiedad.
- `tvalue` (Tipado): idem.

Patrón: se dan las funciones que la propiedad o el predicado necesitan y que no se piden en el ej. 1.

## 5. Ejemplos

- Valores con nombre definidos en la base y reusados por varias funciones: `ejAc`, `ejSeco` (Acueductos); `ej1`, `ej2` (Calabozos); `ej` (Animaciones).
- Un ejemplo paramétrico: `redCon dir = Switch (const dir) ...` (Incidente) se usa con `Izq` y `Der`.
- La salida de una función es entrada de otra: en Calabozos, `mapa ej1 = [pathAlA, pathAlB, pathAlC]` y después `liberarPreso pathAlB ej1`.
- Cada función tiene 2 a 5 ejemplos: los valores con nombre más casos chicos en línea (el constructor base, el `Nothing`, la lista vacía).
- Hay ejemplos que desarman la lectura ingenua: `rutasAServidores 5 (redCon Izq) = [[Izq]]` (el firewall bloquea una rama), `distASalida ej1 = Nothing`.
- Los predicados de los ejemplos se escriben con lambdas, secciones o `const`: `(\i -> i > 10)`, `const False`, `(\c -> c < 4)`.

## 6. Tipos de funciones del ej. 1

| Tipo | Ejemplos reales |
|---|---|
| Evaluar con una decisión dinámica | `pesoTotal` (Sustituto), `caudalFinal`, `intensidadRestante` (`Maybe`) |
| Transformar con un parámetro fijo | `escalarPorciones n`, `cambioDeGuardia f g`, `alargar k` |
| Parámetro que cambia en la recursión | `ingredientesDelNivel (n-1)`, `intensidadRestante (i+p)` |
| Colapsar mirando el resultado **ya procesado** | `combinarFirewalls`, `preMezclar`, `comprimirAcueducto`, `normaliza` |
| Eliminar o resolver un constructor | `resolverSustitutos`, `nucleoRamificado`, `liberarPreso` |
| Caminos | `rutasAServidores :: ... -> [Ruta]`, `caminoAlPrimerFiltroSeco :: ... -> Maybe [Tramo]`, `mapa` |
| Dos cosas a la vez (tupla) | `pasosHastaBloqueo` con auxiliar `Red -> Ataque -> (Int, Maybe Ataque)` |
| Elegir entre `Maybe` | `distASalida` |

Cada parcial mezcla 4 o 5 tipos distintos. Siempre hay al menos un `Maybe`, una transformación y una trampa de "original contra procesado".

**Un solo recorrido** (según el usuario, que rindió Recetas e Incidente):
- En el ej. 1 de los reales, ninguna función recorre la estructura más de una vez.
- Lo único que se llama sobre un hijo es la observación dada que lee el constructor con función (`saboresDe` en Recetas).
- Cuando hacen falta dos datos de cada parte, se devuelven juntos en una tupla (`pasosHastaBloqueo` en Incidente).
- Las funciones del ej. 5 de Recetas combinan varias, pero son sobre listas y son el último ejercicio: no cuentan.

## 7. La demostración

| Parcial | Propiedad | De dónde sale el lema |
|---|---|---|
| Incidente | `para todo i, intensidadRestante i . combinarFirewalls = intensidadRestante i` | `if` anidado con `&&` (dado como Ayuda 2); `i` cambia en `Servidor` |
| Recetas | `para todo n. pesoTotal . escalarPorciones n = (*n) . pesoTotal` | `saboresDe (escalarPorciones n r) = saboresDe r`, más que `(*n)` es estricta (`if`) |
| Acueductos | `maximoCaudal . comprimirAcueducto = maximoCaudal` | el auxiliar de comprimir, por casos |
| Calabozos | `cantCeldas . appDup (liberarMuchos . mapa) = const 0` | definiciones dadas |

- Siempre relaciona una función **semántica** con una **transformación** del ej. 1, escrita como igualdad de funciones (con `.`), así se usa extensionalidad.
- El lema no se regala (salvo la Ayuda 2 de Incidente): sale del constructor con función adentro (la transformación tiene que preservar lo que lee el predicado) o del auxiliar de la transformación.
- Los casos que no se desarrollan son el relleno (`Montaje`, `Divergencia`) o el caso más largo (`Switch`, `Bifurcacion`).
- La demo usa las definiciones **del alumno**: si su ej. 1 es distinto, su demo cambia.

## 8. Ej. 5 (solo en el de 5 ejercicios)

- Recetas: "Definir sin recursión explícita. Se pueden usar: `compare`, `sortBy`, `groupBy`." La lista de funciones permitidas va en el enunciado, con tipos.
- (a) agrega datos de una función del ej. 1 (agrupar y sumar, ordenado); (b) usa (a) para responder una pregunta (`alcanzaLaDespensa`).

## 9. Cómo corrige

Una letra por inciso (`B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`), sin puntos. Grilla con una columna por inciso: 1a-1e, demo (planteo, caso base, casos inductivos, lema), esquemas (tipo y definición de cada uno), 4a-4e y 5a-5b. Detalle en `.claude/skills/profe-calificador-pf/calibracion.md`.
