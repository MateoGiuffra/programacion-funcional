# Lo que pidió el profe

Sale de las marcas en rojo de tres resoluciones (la propia y otras dos; de una de ellas solo hay notas ya volcadas en `01-enunciado-propuesto.md`). `[?]` = letra dudosa. "(deducido)" = no está escrito por el profe.

## Ej 1 - Recursión explícita

**a) pesoTotal**
- `Sustituto`: `if f (saboresDe r1) then pesoTotal r1 else pesoTotal r2`. Nunca sumar las dos.

**b) escalarPorciones**
- Reconstruir cada constructor, escalando todas las subrecetas (en `Sustituto`, ambas). `f` y los sabores no cambian.

**c) ingredientesDelNivel**
- "La consigna pide ing. en el nivel dado" [?]: no sirve cortar con `[]` en los nodos internos cuando `n /= 0`, ni bajar solo cuando `n == 0`.
- `n == 0` se pregunta en el ingrediente; un helper "esCero" que envuelve todos los casos se contradice con bajar a `n-1`.
- `Montaje`: no olvidar `r3` ("¿r3?").

**d) preMezclar**
- "El análisis debe ser sobre la rec." [?]: decidir si son dos ingredientes mirando las partes **ya premezcladas**, no `r1` y `r2` originales.

**e) resolverSustitutos**
- La condición **no** se evalúa sobre la opción ya resuelta. Marcado en dos resoluciones: "MAL" sobre `saboresDe (resolver... r1)`, y "Calculo saboresDe para r1 rec" [?].
- Va `f (saboresDe r1)` con el `r1` original; la recursión se usa solo en las ramas (deducido).
- Motivo probable (deducido): `saboresDe (Sustituto _ r1 _) = saboresDe r1`, así que resolver puede cambiar los sabores.

## Ej 2 - Demostración

La grilla separa: planteo, caso base, casos inductivos y **lema**.

**Planteo**
- Orden de cuantificadores: `para todo n` primero y `r` adentro (flechas rojas invirtiendo "para todo r. para todo n.").
- Hay una anotación roja junto a la línea de "inducción estructural" ("Sea..." [?]). Conviene introducir `n` y `r` antes de inducir (deducido).
- Declarar `PROP:` antes de empezar (confirmado por el usuario). Formato completo en la skill `profe-pf`.
- Paréntesis en ambos lados al aplicar extensionalidad: "Falta paréntesis" en `((*n) . pesoTotal) r`.
- `(*n) g = g * n` es **sección de operadores**, no beta reducción.
- Una corrección dice "El ppio de ext. no lo pondría acá" [?] junto a `¿para todo r :: Receta. para todo n :: Int. ...?`. Según el usuario: **no declarar tipos en la extensionalidad**. Los tipos van solo en `Sea r :: Receta, n :: Int.`, justo antes del principio de inducción.
- Los 4 casos con HI (una por subreceta) y TI. Marcado "¿TI?" por dejar `Montaje` sin tesis.
- `Montaje` se plantea (HI y TI); no se pedía desarrollarlo (confirmado por el usuario).

**Lemas**
- `saboresDe`: `¿ para todo n. para todo r. saboresDe (escalarPorciones n r) = saboresDe r ?`
  - Por inducción estructural sobre `r`.
  - Marcado: "Para todo n" (faltaba cuantificar `n` en el enunciado del lema).
- If: `h (if c then x else y) = if c then h x else h y`, con `h = (*n)`.
  - Junto a ese paso: "(*n) estricta" y "[cond.?] no es ⊥" [?]. En otra resolución: "te falta que (*n) es estricta". No alcanza con citar "propiedad del if": hay que decir la hipótesis, o hacer casos sobre `c` (deducido).
- El lema importante es el de `saboresDe`: probar solo el del `if` no lo reemplaza.

**Pasos marcados mal**
- `Sustituto`, LI: aplicar `pesoTotal.2` y obtener una **suma** de las dos ramas ("No"). `pesoTotal.2` es un `if`.
- `Sustituto`, LD: el mismo error (`pesoTotal.2` subrayado).
- Caso base: de `(*n) g` a `n * g` solo con `(*)`: "Faltó conmut". Escribir la conmutatividad.
- `Mezcla`, LD: justificar con "arit" subrayado, con una nota ilegible [?] que parece pedir la propiedad concreta. Escribir "distributiva" y los pasos de `(*)`.

## Ej 3 - Esquemas
- Tipo y definición de ambos, con un argumento por constructor y en orden.
- En `rec`, cada subreceta va junto a su resultado (`r1 rec1 r2 rec2`). Esta forma recibió tilde.

## Ej 4 - Reescritura
- Usar `fold` si alcanza: "¿Por qué no foldRec?" por usar `rec` en `ingredientesDelNivel`.
- Con `flip`, las funciones del fold reciben `n` **después** de los resultados, y las 4 tienen que tener esa forma:
  - Constructores pelados dentro de `flip (fold ...)`: "No tipan con flip", "MAL".
  - Usar `n` sin ligarlo en la lambda: "Var. no ligada".
- Los tipos de cada lambda tienen que cerrar: "No tipa" por pasarle a `f` una `Receta` en lugar de `[Sabor]`.
- Un error del ej 1 reaparece: "Arrastra error".
- Junto a `pesoTotal` con `rec` y `saboresDe` hay una nota ilegible ("No redef..." [?]).
- `pesoTotal` con `rec` y `f (saboresDe r1)` sobre la subreceta original recibió tilde en una resolución.

## Ej 5 - Listas
- Ofrecidas: `compare`, `sortBy`, `groupBy`.
- El comparador de `sortBy` devuelve `Ordering`, no `Bool`.
- `alcanzaLaDespensa`: usar `listaDeCompras` ("No usa listaDeCompras" [?]; no está confirmado que el enunciado lo exigiera). Sin sumar repetidos, la comparación da mal igual.
- Sentido de la comparación: lo que hay `>=` lo que se necesita ("Al revés").
- Los auxiliares con `foldr` tienen que tipar (caso base incluido) y no dejar variables sin usar ("No tipa", "No se usa").
