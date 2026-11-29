---
name: generador-parciales-pf
description: Genera parciales NUEVOS y originales de Programación Funcional (UNQ, Haskell) con la forma de los parciales reales del profe actual (descripción narrativa que define la semántica, ADT con un constructor que lleva una función, 4 o 5 ejercicios - recursión explícita, demo por inducción, esquemas fold/rec, reescritura y, en el más fácil, listas). Usar cuando el usuario pida "generame un parcial", "otro parcial de práctica", "parcial fácil/difícil", "más demos", "uno como el de Recetas/Incidente", o un recuperatorio de práctica. Deja enunciado y soluciones en archivos separados en parciales/generados/.
---

# Generador de parciales de PF (UNQ)

- Evidencia de cada regla, con citas a los parciales reales: [anatomia.md](anatomia.md). Leerla antes de generar.
- Dominios usados, tonos y mecánica para inventar: [catalogo.md](catalogo.md).
- Formato de las demos: skill `profe-pf`. Escala de corrección: skill `profe-calificador-pf`.
- Verificación automática del enunciado y las soluciones: [verificar.py](verificar.py).

## 1. Parámetros (preguntar solo lo que falte)

- `nivel`:
  - `parcial` (default): como Recetas. **5 ejercicios.**
  - `dificil` (o `recu`): como Incidente, Acueductos o Calabozos. **4 ejercicios**, con un ej. 1 más denso.
  - `facil` / `medio`: precalentamiento. No imitan un parcial real (sin ej. 5, ADT de 3 constructores, demo sin lema o con uno).
- `enfasis`: `balanceado` (default) o `demos` (propiedad con dos lemas o con generalización). El usuario está flojo en demos: ante la duda, `demos`.
- `dominio` y `tono`: si no los da, elegir uno que no esté en las tablas de [catalogo.md](catalogo.md).
- "Subí de a poco": mirar `parciales/generados/` y generar un nivel por encima del último.

## 2. Esqueleto fijo

```
Título + aclaraciones (libro abierto)
Descripción narrativa + Base para copiar (tipos, funciones dadas, ejemplos con nombre)
Ejercicio 1 - Recursión explícita        a..d (dificil) / a..e (parcial)
Ejercicio 2 - Demostración               una propiedad
Ejercicio 3 - Esquemas                   "Dar los tipos y escribir los esquemas de recursión estructural y primitiva para <T>."
Ejercicio 4 - Reescritura                todas las del ej. 1, sin recursión explícita fuera de los esquemas
Ejercicio 5 - Listas (solo `parcial`)    2 funciones sin recursión explícita, con funciones de biblioteca listadas
Pruebas
```

No sumar ejercicios (BONUS, tipos sueltos, evaluación paso a paso): los parciales actuales no los tienen.

## 3. La descripción (lo más importante)

El parcial se sostiene en la descripción. Las consignas del ej. 1 dicen "que describe ..." y confían en ella.

- **1 a 3 párrafos** con una situación, personajes y una voz propia. Los conceptos clave en **negrita**.
- Define **qué hace cada constructor** con el valor que se calcula: qué suma, qué corta, qué decide y en qué orden se recorre. También las reglas de borde: empates, qué pasa si algo falla, si una condición mira lo original o lo ya procesado.
- Cada regla que una función necesita está en la descripción o en un ejemplo. No se repite en la consigna.
- Comentarios cortos al lado de cada constructor en el bloque de código, como resumen. No reemplazan la descripción.
- **Tono distinto en cada parcial.** Elegir un registro que no tenga ninguno de los últimos 3 generados (lista en [catalogo.md](catalogo.md)). El tono se nota en la descripción, en los nombres y en los ejemplos.
- Sin instrucciones de uso de los bloques ni menciones a `Show`/`Eq`/`deriving` en la prosa.

## 4. El tipo de datos

- **3 o 4 constructores**, aridad recursiva fija (1 o 2). Prohibido un campo `[T]` del propio tipo.
- **Sin constructor de relleno.** Cada constructor tiene que traer un comportamiento propio en al menos una función del ej. 1. Prohibido uno que repite a otro con un hijo más (`Montaje r r r` junto a `Mezcla r r`, `Divergencia a a a` junto a `Confluencia a a`): solo agrega escritura y chances de error. Prueba: si las ecuaciones de ese constructor salen copiando las de otro y agregando un término, sobra.
- En `parcial` y `dificil`, **un constructor lleva una función** que mira algo **calculado**: un acumulador, una observación dada en la base o el resultado de su subestructura. Variar el efecto entre parciales: bloquear, elegir entre dos, anular, ordenar, repetir, transformar. A lo sumo 1 de cada 3 generados puede no tenerlo; en ese caso, usar parámetros de tipo (`T a`, `T g r`).
- Tipos auxiliares chicos si hacen falta (caminos: `data Parte = ...`, `type Camino = [Parte]`).
- Variar la **forma** respecto de los últimos generados, no solo los nombres.

## 5. La base: funciones dadas y ejemplos

- **Funciones dadas:** la observación que lee el constructor con función (como `saboresDe` en Recetas) y las que la propiedad necesita pero el ej. 1 no pide. Con ecuaciones numeradas (`f.1`, `f.2`) para citarlas en la demo.
- **Ejemplos con nombre (2 a 4)** con significado en el dominio (`flete`, `cocina`; no `ej1`). Cada función del ej. 1 se prueba con al menos uno de ellos.
- **Reusar:** la salida de un inciso se usa como entrada de otro (un camino que da una función se usa en otra), y un mismo valor atraviesa varios incisos.
- Por función, **2 a 5 ejemplos**: los valores con nombre y casos chicos en línea (constructor base, `Nothing`, lista vacía).
- **Al menos un ejemplo trampa** por función con trampa: uno que da distinto si se mira lo original en vez de lo procesado (o al revés), o si se olvida una regla de la descripción.
- Las funciones de los ejemplos se escriben con lambdas, secciones o `const`: `(<= 2)`, `even`, `(\k -> k > 10)`.

## 6. Ejercicio 1

- 4 funciones (`dificil`) o 5 (`parcial`), de **tipos distintos** (tabla en [anatomia.md](anatomia.md), sección 6). Siempre: al menos un `Maybe`, una transformación que devuelve el tipo, y una función cuya trampa es original contra procesado.
- `dificil` además: un parámetro que cambia en la recursión (acumulador hilado) y una función que necesita devolver dos cosas o combinar `Maybe`.
- **Un solo recorrido** (regla del usuario, ver [anatomia.md](anatomia.md), sección 6). Ninguna función del ej. 1 llama a otra función recursiva sobre un hijo: ni a otra del ej. 1 ni a una auxiliar propia. Única excepción: la observación dada que lee el constructor con función (`saboresDe`, `generos`).
  - Si una función necesita dos datos de cada parte, los devuelve juntos en una tupla, en la misma pasada (`pasosHastaBloqueo`). Eso queda solo para `dificil`.
  - El ej. 5 (listas) sí puede combinar varias funciones.
  - Prueba: en las soluciones, buscar ecuaciones con `g p`, donde `g` es recursiva sobre el tipo y `p` es un hijo. Si aparece una, rediseñar la función. Caso real: `minutoDeInicio` (006) usaba `duracion p1` en `Tanda`, y se cambió por `primerTemaDe`.
- Sin AYUDAs (sección 9): solo el tipo de cada función.

## 7. Ejercicio 2: la propiedad

- Relaciona una función semántica con una transformación del ej. 1, como igualdad de funciones: `sem . trans = sem`, `para todo k. sem . trans k = (op k) . sem`, `para todo f. obs . trans f = map f . obs`.
- **Tiene que necesitar al menos un lema**, y que salga del diseño:
  - el constructor con función lee una observación, y la transformación la preserva: lema `obs (trans x) = obs x` por inducción;
  - la transformación usa un auxiliar por casos: un lema por auxiliar, por casos;
  - hay un `if` del que hay que sacar una función: estrictez, o casos sobre la condición.
- `dificil` o `enfasis=demos`: un parámetro de la semántica que cambia en la recursión. La HI queda `para todo` ese parámetro (ver `profe-pf`, "Excepción: el parámetro cambia en la recursión").
- Sin relleno, se desarrollan **todos** los casos. No escribir "no desarrollar el caso X".
- La propiedad vale con las definiciones de las soluciones. Avisar en las soluciones si con otra definición razonable deja de valer.

## 8. Ejercicio 5 (solo `parcial`)

- "Definir sin recursión explícita. Se pueden usar las siguientes funciones:" y un bloque con sus tipos (`compare`, `sortBy`, `groupBy`, `lookup`, `elem`, `filter`, ...; los de `Data.List` con comentario). Agregar el `import` en la base.
- (a) agrega, filtra o reordena datos que da una función del ej. 1; (b) responde una pregunta del dominio usando (a) o funciones del ej. 1.
- No copiar la forma de Recetas ("agrupar, sumar y ordenar por nombre"): cambiar el criterio de orden, la agregación o la pregunta.

## 9. Sin ayudas (preferencia del usuario)

El usuario quiere descubrir solo qué auxiliar, lema o caso usar. No poner: AYUDA, ATENCIÓN, pista, sugerencia, "usar `f`" en un punto, "el fold puede devolver una función", "no sale por recursión estructural pura", "se prueba por casos", "desarrollar solo X", nombres o cantidad de lemas. Sí se puede: el **tipo** de cada función pedida, las funciones dadas en la base (sin decir dónde usarlas), y lemas de listas estándar como "se pueden usar sin demostrar", sin decir dónde.

Los parciales reales sí traen ayudas (Incidente: "Sugerencia" y "Ayuda 2"). Acá se sacan a propósito.

## 10. Nombres

- Funciones del enunciado: nombres descriptivos del dominio (`rotos`, `dondeEsta`), nunca `f`, `g`, `h`.
- Función cualquiera: `f`, `g`, `h`. Valor cualquiera: `x`, `y`, `z` (`xs`, `ys`).
- No calcar nombres de un parcial real ni de sus forks.

## 11. Formato "copiar y listo" del enunciado

El usuario copia bloques del `.md` a su `.hs`, en orden.

1. **Base para copiar**, después de la descripción: `import`s, `type`, `data`, funciones dadas y ejemplos. Compila tal cual.
   - `deriving (Show, Eq)` en cada `data`. Si un constructor guarda una función: `instance Show` manual con `showsPrec` (para que `Just (...)` salga con paréntesis), la función se muestra `<fun>`, sin `Eq`. Sin comentario ni explicación.
   - Anotación de tipo en cada ejemplo.
2. **Un bloque por cosa a implementar:** signatura + `nombre = undefined`. La prosa y los ejemplos `f x = y` van afuera del bloque. Esquemas sin signatura (`foldT = undefined`): el tipo es parte del ejercicio. Reescrituras con nombre primado (`f' :: ...`).
3. **Demo:** la propiedad en un bloque con `¿ ... ?` y los lemas de listas dados. Sin plantilla de casos.
4. **Pruebas:** `main` con un `print (...) -- esperado` por ejemplo del enunciado, más la comparación de cada reescritura con su original y la propiedad sobre los ejemplos. Con `undefined` compila y falla recién al ejecutar.
5. Sin puntajes: el profe corrige con letras por inciso.

## 12. Soluciones (`-soluciones.md`)

- Código con ecuaciones numeradas (`f.1`), mismos nombres que los stubs (y primados), auxiliares incluidas.
- Demo completa en el formato de `profe-pf`: PROP/DEM, extensionalidad, `Sea` con tipos, todos los casos planteados (HI/TI) antes de desarrollar, LI/LD justificando cada paso, `VALE ESTE CASO`, y cada lema enunciado, planteado y demostrado.
- **Qué mira la corrección**, por ejercicio: errores típicos con la marca que pondría el profe ("Arrastra error", "No tipa", "¿Por qué no foldX?", "Falta lema", "Al revés") y qué letra dejan, según `profe-calificador-pf/calibracion.md`.
- Columnas de la grilla de este parcial, para usar con `profe-calificador-pf`.
- Nota final: forma y tono elegidos, de qué parcial real toma cada mecánica, y qué se verificó.

## 13. Proceso

1. Leer [anatomia.md](anatomia.md) y la tabla de usados de [catalogo.md](catalogo.md). Mirar `parciales/generados/`.
2. Elegir tono, dominio y forma distintos de los últimos 3. Diseñar el ADT y revisar la sección 4.
3. Escribir en el scratchpad las funciones del ej. 1, las dadas y los ejemplos. **Diseñar la propiedad junto con el ADT**: decidir de dónde sale el lema antes de cerrar los constructores.
4. Esquemas, reescrituras y funciones del ej. 5.
5. Ejecutar todo con `runghc` y sacar cada resultado esperado de la ejecución, nunca a mano. Escribir también la versión equivocada de cada trampa y elegir ejemplos que la detecten.
6. Redactar descripción, enunciado y soluciones. Guardar (sección 15).
7. Verificar con la checklist.

## 14. Checklist (no entregar sin pasarla)

- [ ] **Modo stubs y modo soluciones:** `python -B verificar.py <enunciado.md> <soluciones.md> <scratchpad>` (en esta carpeta) da `OK` en los dos. Requisitos del script:
  - la base es el primer bloque ```haskell y las pruebas el último;
  - las soluciones no repiten `import`s ni lo que ya está en la base;
  - cada `print` de las pruebas lleva el resultado esperado en un comentario.
- [ ] Cada salida esperada coincide también con la que dice la prosa del inciso.
- [ ] **Cada trampa que afirman las soluciones** se prueba en el scratchpad con una versión equivocada escrita a propósito: el ejemplo trampa tiene que dar distinto. Si ningún ejemplo la detecta, agregar uno que sí lo haga.
- [ ] Cada reescritura da lo mismo que su original en todos los ejemplos y en casos extra.
- [ ] La propiedad y cada lema valen en muchos casos probados (incluidos casos borde y varios valores del parámetro).
- [ ] La demo, paso a paso: cada `=` usa una ecuación numerada, la HI con el parámetro correcto, un lema demostrado o un lema de listas dado. Sin propiedades falsas.
- [ ] Hay al menos un lema, y sale de la sección 7.
- [ ] Un solo recorrido en el ej. 1 (sección 6): ninguna ecuación llama a otra función recursiva sobre un hijo, salvo la observación dada.
- [ ] Ningún constructor de relleno (sección 4). Ningún `[T]` recursivo.
- [ ] Cada función tiene ejemplos con valores con nombre y al menos uno trampa donde corresponde.
- [ ] Cada regla que usa una solución está en la descripción o en un ejemplo. Nada ambiguo.
- [ ] Funciones totales en lo que tocan los ejemplos y la demo (o la precondición está escrita).
- [ ] Cantidad de ejercicios según el nivel (4 o 5) y cantidad de funciones según el nivel.
- [ ] Sin ayudas (sección 9), sin puntajes, sin `Show`/`Eq` en la prosa.
- [ ] Tono, dominio y forma distintos de los últimos 3 generados y de los reales.
- [ ] `fold`/`rec` con un argumento por constructor; `rec` pedido igual aunque ninguna función lo necesite (el enunciado real siempre pide ambos), y al menos una función lo aprovecha.

## 15. Salida

- `parciales/generados/NNN-<dominio-kebab>-<nivel>.md`: solo el enunciado.
- `parciales/generados/NNN-<dominio-kebab>-<nivel>-soluciones.md`: soluciones.
- `NNN` = siguiente número de 3 dígitos. Ningún `.hs` en `parciales/generados/`.
- Agregar el parcial a la tabla de generados de [catalogo.md](catalogo.md).
- Reportar en pocas líneas: archivos, tono, forma, nivel y propiedad, sin pegar el parcial ni la solución.
- Commits: siempre sin atribución a Claude.
