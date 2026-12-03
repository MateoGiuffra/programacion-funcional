# Recetas: parcial de referencia (resuelto para 10)

Enunciado reconstruido del parcial del 26/11 y resolución completa. Sale de las soluciones del repo, de dos resoluciones aprobadas (7 y 8) y de la demo de un compañero. Todo el código se probó con `runghc`.

**Cómo corrige el profe:** una letra por inciso (`B` > `B-` > `B--` > `R+` > `R` > `R-` > `R--` > `—`).

- **Lo que más decide es el código** (ej. 1, 3 y 4). Los aprobados tenían 13 o 14 de esas 14 celdas en zona B; los desaprobados, 8 o 9.
- El 7 aprobó con **el ej. 5 en blanco**. Si falta tiempo, dejá lo último para el final.
- **Lema:** si no llegás a demostrarlo, **enuncialo igual** con sus `para todo`. Enunciado sin demo sacó `R`; ausente, `—`.
- Un error del ej. 1 se paga otra vez en el ej. 4 ("Arrastra error"). Revisá el 1 antes de reescribir.

## Enunciado

Una receta puede ser un **ingrediente** (nombre, peso en gramos y sabores que aporta), una **mezcla** de dos preparaciones, un **montaje** de tres preparaciones, o un **sustituto**: una condición sobre sabores, una preparación original y una sustituta. En un `Sustituto` se usa **una sola** de las dos: la original si sus sabores cumplen la condición; si no, la sustituta.

```haskell
type Nombre = String
type Gramos = Int
type Sabor  = String

data Receta = Ingrediente Nombre Gramos [Sabor]
            | Sustituto ([Sabor] -> Bool) Receta Receta
            | Mezcla Receta Receta
            | Montaje Receta Receta Receta

-- dada
saboresDe :: Receta -> [Sabor]
saboresDe (Ingrediente _ _ ss) = ss                                            -- saboresDe.1
saboresDe (Sustituto _ r1 _)   = saboresDe r1                                  -- saboresDe.2
saboresDe (Mezcla r1 r2)       = saboresDe r1 ++ saboresDe r2                  -- saboresDe.3
saboresDe (Montaje r1 r2 r3)   = saboresDe r1 ++ saboresDe r2 ++ saboresDe r3  -- saboresDe.4
```

**Ejercicio 1 (recursión explícita).**

- **a)** `pesoTotal :: Receta -> Gramos`: gramos totales. De un `Sustituto` solo cuenta la opción que se usa.
- **b)** `escalarPorciones :: Int -> Receta -> Receta`: multiplica por `n` el peso de todos los ingredientes.
- **c)** `ingredientesDelNivel :: Int -> Receta -> [Nombre]`: nombres de los ingredientes del nivel `n` (la raíz es el nivel 0). En un `Sustituto` se consideran las dos opciones.
- **d)** `premezclar :: Receta -> Receta`: cada `Mezcla` que, una vez premezcladas sus partes, es de dos ingredientes, pasa a ser un único ingrediente: nombre `n1 ++ " + " ++ n2`, suma de gramos y sabores de ambos.
- **e)** `resolverSustitutos :: Receta -> Receta`: la receta sin `Sustituto`; cada uno se reemplaza por la opción que le corresponde, resuelta a su vez.

**Ejercicio 2.** Demostrar: `¿ para todo n. pesoTotal . escalarPorciones n = (*n) . pesoTotal ?`. El caso `Montaje` se plantea (HI y TI) pero no se pide desarrollarlo.

**Ejercicio 3.** Tipo y definición de los esquemas de recursión estructural y primitiva para `Receta`.

**Ejercicio 4.** Redefinir las funciones del ej. 1 (a a e) sin recursión explícita, usando los esquemas.

**Ejercicio 5.** Sin recursión explícita. Se pueden usar `compare`, `sortBy`, `groupBy` (de `Data.List`) y `lookup`.

- **a)** `listaDeCompras :: Receta -> [(Nombre, Gramos)]`: gramos de cada ingrediente, sin nombres repetidos (se suman), ordenado por nombre. En un `Sustituto` se incluyen las dos opciones.
- **b)** `alcanzaLaDespensa :: [(Nombre, Gramos)] -> Receta -> Bool`: si en la despensa hay cantidad suficiente de cada ingrediente. Usar `listaDeCompras`.

## Ejercicio 1

### a) pesoTotal

```haskell
pesoTotal :: Receta -> Gramos
pesoTotal (Ingrediente _ g _) = g                                         -- pesoTotal.1
pesoTotal (Sustituto f r1 r2) = if f (saboresDe r1)
                                  then pesoTotal r1
                                  else pesoTotal r2                       -- pesoTotal.2
pesoTotal (Mezcla r1 r2)      = pesoTotal r1 + pesoTotal r2               -- pesoTotal.3
pesoTotal (Montaje r1 r2 r3)  = pesoTotal r1 + pesoTotal r2 + pesoTotal r3  -- pesoTotal.4
```

- `Sustituto` es un `if`, **nunca una suma** de las dos ramas.
- La condición mira `saboresDe r1`: los sabores de la **original**.
- Sin paréntesis de más: `pesoTotal r1 + pesoTotal r2`, no `(pesoTotal r1) + (pesoTotal r2)`. El 7 los puso y sacó `B-` (motivo probable).

### b) escalarPorciones

```haskell
escalarPorciones :: Int -> Receta -> Receta
escalarPorciones n (Ingrediente m g ss) = Ingrediente m (n * g) ss               -- escalarPorciones.1
escalarPorciones n (Sustituto f r1 r2)  =
  Sustituto f (escalarPorciones n r1) (escalarPorciones n r2)                    -- escalarPorciones.2
escalarPorciones n (Mezcla r1 r2)       =
  Mezcla (escalarPorciones n r1) (escalarPorciones n r2)                         -- escalarPorciones.3
escalarPorciones n (Montaje r1 r2 r3)   =
  Montaje (escalarPorciones n r1) (escalarPorciones n r2) (escalarPorciones n r3) -- escalarPorciones.4
```

- En `Sustituto` se escalan **las dos** opciones, y `f` queda igual.
- No olvides el `n` en ninguna llamada recursiva. Faltarlo en todas sacó `R-`.

### c) ingredientesDelNivel

```haskell
ingredientesDelNivel :: Int -> Receta -> [Nombre]
ingredientesDelNivel n (Ingrediente m _ _) = if n == 0 then [m] else []
ingredientesDelNivel n (Sustituto _ r1 r2) =
  ingredientesDelNivel (n-1) r1 ++ ingredientesDelNivel (n-1) r2
ingredientesDelNivel n (Mezcla r1 r2)      =
  ingredientesDelNivel (n-1) r1 ++ ingredientesDelNivel (n-1) r2
ingredientesDelNivel n (Montaje r1 r2 r3)  =
  ingredientesDelNivel (n-1) r1 ++ ingredientesDelNivel (n-1) r2 ++ ingredientesDelNivel (n-1) r3
```

- `n == 0` se pregunta **solo en el ingrediente**. Los nodos internos bajan siempre con `n-1`. Si `n` queda negativo, los ingredientes devuelven `[]` y listo.
- El 7 repitió `if n == 0 then [] else ...` en los tres nodos internos y sacó `B--`. Funciona, pero no conviene.
- En `Montaje` no olvides `r3` ("¿r3?").

### d) premezclar

```haskell
premezclar :: Receta -> Receta
premezclar (Ingrediente n g ss) = Ingrediente n g ss
premezclar (Sustituto f r1 r2)  = Sustituto f (premezclar r1) (premezclar r2)
premezclar (Mezcla r1 r2)       = juntar (premezclar r1) (premezclar r2)
premezclar (Montaje r1 r2 r3)   = Montaje (premezclar r1) (premezclar r2) (premezclar r3)

juntar :: Receta -> Receta -> Receta
juntar (Ingrediente n1 g1 ss1) (Ingrediente n2 g2 ss2) =
  Ingrediente (n1 ++ " + " ++ n2) (g1 + g2) (ss1 ++ ss2)
juntar r1 r2 = Mezcla r1 r2
```

- **La decisión se toma sobre las partes ya premezcladas** (`juntar (premezclar r1) (premezclar r2)`). Mirar `r1` y `r2` originales sacó `R-`.
- El separador es `" + "`, con espacios.
- Ejemplo: `Mezcla (Mezcla cacao huevo) harina` queda en `Ingrediente "cacao + huevo + harina"`.

### e) resolverSustitutos

```haskell
resolverSustitutos :: Receta -> Receta
resolverSustitutos (Ingrediente n g ss) = Ingrediente n g ss
resolverSustitutos (Sustituto f r1 r2)  = if f (saboresDe r1)
                                            then resolverSustitutos r1
                                            else resolverSustitutos r2
resolverSustitutos (Mezcla r1 r2)       = Mezcla (resolverSustitutos r1) (resolverSustitutos r2)
resolverSustitutos (Montaje r1 r2 r3)   =
  Montaje (resolverSustitutos r1) (resolverSustitutos r2) (resolverSustitutos r3)
```

- **La condición va sobre `r1` original:** `f (saboresDe r1)`. Evaluarla sobre la receta ya resuelta (`saboresDe (resolverSustitutos r1)`) sacó `R-` y `R--`. Resolver puede cambiar los sabores.
- La recursión va **solo en las ramas** del `if`.

## Ejercicio 2: demostración

### Planteo

```
PROP: ¿ para todo n. pesoTotal . escalarPorciones n = (*n) . pesoTotal ?
DEM:
Por principio de extensionalidad, es equivalente decir
¿ para todo n. para todo r. (pesoTotal . escalarPorciones n) r = ((*n) . pesoTotal) r ?
Por def. de (.), en ambos lados, es equivalente decir
¿ para todo n. para todo r. pesoTotal (escalarPorciones n r) = (*n) (pesoTotal r) ?
Sea r :: Receta, n :: Int.
Por principio de inducción estructural, sobre la estructura de r.

casoBase) r = Ingrediente m g ss
  TI) ¿ pesoTotal (escalarPorciones n (Ingrediente m g ss)) = (*n) (pesoTotal (Ingrediente m g ss)) ?

casoInductivo1) r = Sustituto f r1 r2
  HI1) ¡ pesoTotal (escalarPorciones n r1) = (*n) (pesoTotal r1) !
  HI2) ¡ pesoTotal (escalarPorciones n r2) = (*n) (pesoTotal r2) !
  TI)  ¿ pesoTotal (escalarPorciones n (Sustituto f r1 r2)) = (*n) (pesoTotal (Sustituto f r1 r2)) ?

casoInductivo2) r = Mezcla r1 r2
  HI1) ¡ pesoTotal (escalarPorciones n r1) = (*n) (pesoTotal r1) !
  HI2) ¡ pesoTotal (escalarPorciones n r2) = (*n) (pesoTotal r2) !
  TI)  ¿ pesoTotal (escalarPorciones n (Mezcla r1 r2)) = (*n) (pesoTotal (Mezcla r1 r2)) ?

casoInductivo3) r = Montaje r1 r2 r3
  HI1) ¡ pesoTotal (escalarPorciones n r1) = (*n) (pesoTotal r1) !
  HI2) ¡ pesoTotal (escalarPorciones n r2) = (*n) (pesoTotal r2) !
  HI3) ¡ pesoTotal (escalarPorciones n r3) = (*n) (pesoTotal r3) !
  TI)  ¿ pesoTotal (escalarPorciones n (Montaje r1 r2 r3)) = (*n) (pesoTotal (Montaje r1 r2 r3)) ?
```

**Checklist del planteo** (cada falta bajó letra):

- La PROP arriba, con `¿ ?`. Cada `¿` cierra con `?`; cada HI va con `¡ !`.
- Los `para todo` en **todas** las líneas, en el mismo orden: `n` antes que `r`. Faltar `para todo n` fue marcado en rojo.
- **Paréntesis en ambos lados** al agregar `r`: `((*n) . pesoTotal) r`. Faltarlos: "Falta paréntesis".
- **Tipos solo en el `Sea`**, nunca en los `para todo` ("El ppio. de ext. no lo pondría acá").
- El `Sea` declara `r` **y** `n`, justo antes de la inducción.
- **Una HI por cada subreceta** y la TI en todos los casos, también en `Montaje` ("¿TI?").
- El profe anotó "Podrías desplegar (*n)" en el 7 y en el 8, sin bajar nota. Si querés, agregá antes del `Sea`: `Por sección de operadores, es equivalente decir ¿ ... = pesoTotal r * n ?`.

### Caso base

```
LI)  pesoTotal (escalarPorciones n (Ingrediente m g ss))
=                                                      -- escalarPorciones.1
     pesoTotal (Ingrediente m (n * g) ss)
=                                                      -- pesoTotal.1
     n * g

LD)  (*n) (pesoTotal (Ingrediente m g ss))
=                                                      -- pesoTotal.1
     (*n) g
=                                                      -- sección de operadores
     g * n
=                                                      -- conmutatividad de (*)
     n * g
VALE ESTE CASO
```

- `(*n) g = g * n` es **sección de operadores**, no "beta reducción" (eso bajó a `B-`).
- **Escribí la conmutatividad.** Saltarla: "Faltó conmut" (`B-`).

### Caso Sustituto (el difícil)

```
LI)  pesoTotal (escalarPorciones n (Sustituto f r1 r2))
=                                                      -- escalarPorciones.2
     pesoTotal (Sustituto f (escalarPorciones n r1) (escalarPorciones n r2))
=                                                      -- pesoTotal.2
     if f (saboresDe (escalarPorciones n r1))
       then pesoTotal (escalarPorciones n r1)
       else pesoTotal (escalarPorciones n r2)
=                                                      -- LEMA-SABORES (con r := r1)
     if f (saboresDe r1)
       then pesoTotal (escalarPorciones n r1)
       else pesoTotal (escalarPorciones n r2)
=                                                      -- HI1
     if f (saboresDe r1)
       then (*n) (pesoTotal r1)
       else pesoTotal (escalarPorciones n r2)
=                                                      -- HI2
     if f (saboresDe r1)
       then (*n) (pesoTotal r1)
       else (*n) (pesoTotal r2)

LD)  (*n) (pesoTotal (Sustituto f r1 r2))
=                                                      -- pesoTotal.2
     (*n) (if f (saboresDe r1) then pesoTotal r1 else pesoTotal r2)
=                                                      -- prop. del if (LEMA-IF), con
                                                       --   h := (*n), c := f (saboresDe r1),
                                                       --   x := pesoTotal r1, y := pesoTotal r2;
                                                       --   (*n) estricta
     if f (saboresDe r1)
       then (*n) (pesoTotal r1)
       else (*n) (pesoTotal r2)
VALE ESTE CASO
```

- **Un paso por `=`.** HI1, HI2 y el lema en un mismo `=`: "¿En qué orden? Son más de un paso" (el 7 sacó `R` en inductivos).
- `pesoTotal.2` da un `if`, **no una suma**.
- **Al citar una propiedad genérica, asigná cada variable en la justificación**, como en las reducciones: `h := (*n)`, `c := ...`, `x := ...`, `y := ...`. Así lo pidió un docente: alcanza con "prop. del if" si decís quién es cada cosa.
- Para sacar `(*n)` de adentro del `if` va **LEMA-IF diciendo que `(*n)` es estricta**. Abrir casos `True`/`False` sobre la condición, sin `⊥`, se marcó con X: "No era necesario, podías usar la prop. del if y f".
- La condición del `if` cambia (`saboresDe (escalarPorciones n r1)`). Eso pide **LEMA-SABORES**: es "el lema importante". Probar solo el del `if` no lo reemplaza (`—`).
- **Variante válida** (la de un compañero): llevar el LD hasta el LI, aplicando HI1 y HI2 "al revés" y LEMA-SABORES al final.

### Caso Mezcla

```
LI)  pesoTotal (escalarPorciones n (Mezcla r1 r2))
=                                                      -- escalarPorciones.3
     pesoTotal (Mezcla (escalarPorciones n r1) (escalarPorciones n r2))
=                                                      -- pesoTotal.3
     pesoTotal (escalarPorciones n r1) + pesoTotal (escalarPorciones n r2)
=                                                      -- HI1
     (*n) (pesoTotal r1) + pesoTotal (escalarPorciones n r2)
=                                                      -- HI2
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2)

LD)  (*n) (pesoTotal (Mezcla r1 r2))
=                                                      -- pesoTotal.3
     (*n) (pesoTotal r1 + pesoTotal r2)
=                                                      -- sección de operadores
     (pesoTotal r1 + pesoTotal r2) * n
=                                                      -- distributiva de (*) sobre (+)
     pesoTotal r1 * n + pesoTotal r2 * n
=                                                      -- sección de operadores (dos veces)
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2)
VALE ESTE CASO
```

- Nombrá la propiedad: **"distributiva"**, no "arit".
- No pierdas el `n`: `pesoTotal (escalarPorciones n r1)`, no `pesoTotal (escalarPorciones r1)`.

### Caso Montaje (no se pedía; por si lo piden)

```
LI)  pesoTotal (escalarPorciones n (Montaje r1 r2 r3))
=                                                      -- escalarPorciones.4
     pesoTotal (Montaje (escalarPorciones n r1) (escalarPorciones n r2) (escalarPorciones n r3))
=                                                      -- pesoTotal.4
     pesoTotal (escalarPorciones n r1) + pesoTotal (escalarPorciones n r2)
       + pesoTotal (escalarPorciones n r3)
=                                                      -- HI1
     (*n) (pesoTotal r1) + pesoTotal (escalarPorciones n r2)
       + pesoTotal (escalarPorciones n r3)
=                                                      -- HI2
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2) + pesoTotal (escalarPorciones n r3)
=                                                      -- HI3
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2) + (*n) (pesoTotal r3)

LD)  (*n) (pesoTotal (Montaje r1 r2 r3))
=                                                      -- pesoTotal.4
     (*n) (pesoTotal r1 + pesoTotal r2 + pesoTotal r3)
=                                                      -- sección de operadores
     (pesoTotal r1 + pesoTotal r2 + pesoTotal r3) * n
=                                                      -- distributiva de (*) sobre (+)
     (pesoTotal r1 + pesoTotal r2) * n + pesoTotal r3 * n
=                                                      -- distributiva de (*) sobre (+)
     pesoTotal r1 * n + pesoTotal r2 * n + pesoTotal r3 * n
=                                                      -- sección de operadores (tres veces)
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2) + (*n) (pesoTotal r3)
VALE ESTE CASO
```

### LEMA-SABORES (el lema importante)

```
¿ para todo n. para todo r. saboresDe (escalarPorciones n r) = saboresDe r ?
DEM:
Sea r :: Receta, n :: Int.
Por principio de inducción estructural, sobre la estructura de r.

casoBase) r = Ingrediente m g ss
  TI) ¿ saboresDe (escalarPorciones n (Ingrediente m g ss)) = saboresDe (Ingrediente m g ss) ?
casoInductivo1) r = Sustituto f r1 r2
  HI1) ¡ saboresDe (escalarPorciones n r1) = saboresDe r1 !
  HI2) ¡ saboresDe (escalarPorciones n r2) = saboresDe r2 !
  TI)  ¿ saboresDe (escalarPorciones n (Sustituto f r1 r2)) = saboresDe (Sustituto f r1 r2) ?
casoInductivo2) r = Mezcla r1 r2
  HI1) ¡ saboresDe (escalarPorciones n r1) = saboresDe r1 !
  HI2) ¡ saboresDe (escalarPorciones n r2) = saboresDe r2 !
  TI)  ¿ saboresDe (escalarPorciones n (Mezcla r1 r2)) = saboresDe (Mezcla r1 r2) ?
casoInductivo3) r = Montaje r1 r2 r3
  HI1) ¡ saboresDe (escalarPorciones n r1) = saboresDe r1 !
  HI2) ¡ saboresDe (escalarPorciones n r2) = saboresDe r2 !
  HI3) ¡ saboresDe (escalarPorciones n r3) = saboresDe r3 !
  TI)  ¿ saboresDe (escalarPorciones n (Montaje r1 r2 r3)) = saboresDe (Montaje r1 r2 r3) ?

casoBase)
LI)  saboresDe (escalarPorciones n (Ingrediente m g ss))
=                                                      -- escalarPorciones.1
     saboresDe (Ingrediente m (n * g) ss)
=                                                      -- saboresDe.1
     ss
LD)  saboresDe (Ingrediente m g ss)
=                                                      -- saboresDe.1
     ss
VALE ESTE CASO

casoInductivo1)
LI)  saboresDe (escalarPorciones n (Sustituto f r1 r2))
=                                                      -- escalarPorciones.2
     saboresDe (Sustituto f (escalarPorciones n r1) (escalarPorciones n r2))
=                                                      -- saboresDe.2
     saboresDe (escalarPorciones n r1)
=                                                      -- HI1
     saboresDe r1
LD)  saboresDe (Sustituto f r1 r2)
=                                                      -- saboresDe.2
     saboresDe r1
VALE ESTE CASO

casoInductivo2)
LI)  saboresDe (escalarPorciones n (Mezcla r1 r2))
=                                                      -- escalarPorciones.3
     saboresDe (Mezcla (escalarPorciones n r1) (escalarPorciones n r2))
=                                                      -- saboresDe.3
     saboresDe (escalarPorciones n r1) ++ saboresDe (escalarPorciones n r2)
=                                                      -- HI1
     saboresDe r1 ++ saboresDe (escalarPorciones n r2)
=                                                      -- HI2
     saboresDe r1 ++ saboresDe r2
LD)  saboresDe (Mezcla r1 r2)
=                                                      -- saboresDe.3
     saboresDe r1 ++ saboresDe r2
VALE ESTE CASO

casoInductivo3)
LI)  saboresDe (escalarPorciones n (Montaje r1 r2 r3))
=                                                      -- escalarPorciones.4
     saboresDe (Montaje (escalarPorciones n r1) (escalarPorciones n r2) (escalarPorciones n r3))
=                                                      -- saboresDe.4
     saboresDe (escalarPorciones n r1) ++ saboresDe (escalarPorciones n r2)
       ++ saboresDe (escalarPorciones n r3)
=                                                      -- HI1
     saboresDe r1 ++ saboresDe (escalarPorciones n r2) ++ saboresDe (escalarPorciones n r3)
=                                                      -- HI2
     saboresDe r1 ++ saboresDe r2 ++ saboresDe (escalarPorciones n r3)
=                                                      -- HI3
     saboresDe r1 ++ saboresDe r2 ++ saboresDe r3
LD)  saboresDe (Montaje r1 r2 r3)
=                                                      -- saboresDe.4
     saboresDe r1 ++ saboresDe r2 ++ saboresDe r3
VALE ESTE CASO
```

- **`para todo n` también en el lema**. Faltarlo fue marcado.
- Sin tiempo: escribí al menos el enunciado con sus `para todo`. Eso sacó `R` en vez de `—`.

### LEMA-IF

```
¿ para todo h estricta. para todo c. para todo x. para todo y.
  h (if c then x else y) = if c then h x else h y ?
DEM:
Sean h :: a -> b estricta, c :: Bool, x :: a, y :: a.
Por análisis de casos sobre c.

caso c = ⊥)
LI)  h (if ⊥ then x else y)
=                                                      -- if.⊥
     h ⊥
=                                                      -- h estricta
     ⊥
LD)  if ⊥ then h x else h y
=                                                      -- if.⊥
     ⊥
VALE ESTE CASO

caso c = True)
LI)  h (if True then x else y)
=                                                      -- if.True
     h x
LD)  if True then h x else h y
=                                                      -- if.True
     h x
VALE ESTE CASO

caso c = False)
LI)  h (if False then x else y)
=                                                      -- if.False
     h y
LD)  if False then h x else h y
=                                                      -- if.False
     h y
VALE ESTE CASO
```

**`(*n)` es estricta:** `(*n) ⊥ = ⊥ * n = ⊥`, porque `(*)` sobre `Int` evalúa sus argumentos. Decirlo. Faltarlo: "te falta que (*n) es estricta".

## Ejercicio 3: esquemas

```haskell
foldReceta :: (Nombre -> Gramos -> [Sabor] -> b)
           -> (([Sabor] -> Bool) -> b -> b -> b)
           -> (b -> b -> b)
           -> (b -> b -> b -> b)
           -> Receta -> b
foldReceta i s m t (Ingrediente n g ss) = i n g ss
foldReceta i s m t (Sustituto f r1 r2)  = s f (foldReceta i s m t r1) (foldReceta i s m t r2)
foldReceta i s m t (Mezcla r1 r2)       = m (foldReceta i s m t r1) (foldReceta i s m t r2)
foldReceta i s m t (Montaje r1 r2 r3)   =
  t (foldReceta i s m t r1) (foldReceta i s m t r2) (foldReceta i s m t r3)

recReceta :: (Nombre -> Gramos -> [Sabor] -> b)
          -> (([Sabor] -> Bool) -> Receta -> b -> Receta -> b -> b)
          -> (Receta -> b -> Receta -> b -> b)
          -> (Receta -> b -> Receta -> b -> Receta -> b -> b)
          -> Receta -> b
recReceta i s m t (Ingrediente n g ss) = i n g ss
recReceta i s m t (Sustituto f r1 r2)  = s f r1 (recReceta i s m t r1) r2 (recReceta i s m t r2)
recReceta i s m t (Mezcla r1 r2)       = m r1 (recReceta i s m t r1) r2 (recReceta i s m t r2)
recReceta i s m t (Montaje r1 r2 r3)   =
  t r1 (recReceta i s m t r1) r2 (recReceta i s m t r2) r3 (recReceta i s m t r3)
```

- Un argumento por constructor, **en el orden del `data`**.
- Los campos que no son recursivos pasan tal cual: la función `f` del `Sustituto` va en los dos esquemas, como `([Sabor] -> Bool)`. Olvidar ese argumento en el tipo sacó `R`.
- En `rec`, cada subreceta va **junto a su resultado** (`r1 rec1 r2 rec2`). Esa forma recibió tilde. Poner primero todas las subrecetas y después todos los resultados (`r1 r2 rec1 rec2`) también sacó `B`.

## Ejercicio 4: reescritura con esquemas

```haskell
saboresDe' :: Receta -> [Sabor]
saboresDe' = foldReceta (\_ _ ss -> ss)
                        (\_ ss1 _ -> ss1)
                        (++)
                        (\ss1 ss2 ss3 -> ss1 ++ ss2 ++ ss3)

pesoTotal :: Receta -> Gramos
pesoTotal = recReceta (\_ g _ -> g)
                      (\f r1 g1 _ g2 -> if f (saboresDe' r1) then g1 else g2)
                      (\_ g1 _ g2 -> g1 + g2)
                      (\_ g1 _ g2 _ g3 -> g1 + g2 + g3)

escalarPorciones :: Int -> Receta -> Receta
escalarPorciones n = foldReceta (\m g ss -> Ingrediente m (n * g) ss)
                                Sustituto
                                Mezcla
                                Montaje

ingredientesDelNivel :: Int -> Receta -> [Nombre]
ingredientesDelNivel = flip (foldReceta (\m _ _ n -> if n == 0 then [m] else [])
                                        (\_ h1 h2 n -> h1 (n-1) ++ h2 (n-1))
                                        (\h1 h2 n -> h1 (n-1) ++ h2 (n-1))
                                        (\h1 h2 h3 n -> h1 (n-1) ++ h2 (n-1) ++ h3 (n-1)))

premezclar :: Receta -> Receta
premezclar = foldReceta Ingrediente Sustituto juntar Montaje

resolverSustitutos :: Receta -> Receta
resolverSustitutos = recReceta Ingrediente
                               (\f r1 s1 _ s2 -> if f (saboresDe' r1) then s1 else s2)
                               (\_ s1 _ s2 -> Mezcla s1 s2)
                               (\_ s1 _ s2 _ s3 -> Montaje s1 s2 s3)
```

**¿fold o rec?** Usá `fold` siempre que alcance ("¿Por qué no foldRec?").

| Función | Esquema | Por qué |
|---|---|---|
| `pesoTotal` | `rec` | la condición necesita la subreceta **original** `r1` para `saboresDe' r1` |
| `escalarPorciones` | `fold` | `n` es fijo: queda afuera, **sin `flip`** |
| `ingredientesDelNivel` | `fold` + `flip` | `n` **cambia** (`n-1`): el fold devuelve funciones `Int -> [Nombre]` |
| `premezclar` | `fold` | solo usa los resultados; los constructores van pelados |
| `resolverSustitutos` | `rec` | igual que `pesoTotal`: la condición mira `r1` original |

- **`flip` solo si el parámetro cambia en la recursión.** Con `n` fijo: "El n no varía, podría evitarse el flip" (`B-`).
- **Con `flip`, las 4 funciones reciben `n` al final**, también la del `Ingrediente`. Constructores pelados dentro de `flip (fold ...)`: "No tipan con flip" (`R--`).
- **`saboresDe` redefinida con fold** (`saboresDe'`). El 7 y el 8 usaron la `saboresDe` dada, con recursión explícita, y los dos sacaron `B-` en 4a. En 4e el 7 usó su `saboresDe'` y sacó `B`.
- Ligá cada variable que usás en la lambda. `\n gr ss -> Ingrediente nom gr ss` deja `nom` sin ligar ("Var. no ligada").
- En `Sustituto`, no olvides pasar `f`: `Sustituto f s1 s2`.

## Ejercicio 5: listas

```haskell
import Data.List (sortBy, groupBy)

ingredientes :: Receta -> [(Nombre, Gramos)]   -- de un Sustituto, las dos opciones
ingredientes = foldReceta (\n g _ -> [(n, g)])
                          (\_ xs ys -> xs ++ ys)
                          (++)
                          (\xs ys zs -> xs ++ ys ++ zs)

mismoNombre :: (Nombre, Gramos) -> (Nombre, Gramos) -> Bool
mismoNombre (n1, _) (n2, _) = n1 == n2

compararNombre :: (Nombre, Gramos) -> (Nombre, Gramos) -> Ordering
compararNombre (n1, _) (n2, _) = compare n1 n2

sumarGrupo :: [(Nombre, Gramos)] -> (Nombre, Gramos)
sumarGrupo ps = (fst (head ps), sum (map snd ps))   -- groupBy no da grupos vacíos

listaDeCompras :: Receta -> [(Nombre, Gramos)]
listaDeCompras = map sumarGrupo . groupBy mismoNombre . sortBy compararNombre . ingredientes

alcanzaLaDespensa :: [(Nombre, Gramos)] -> Receta -> Bool
alcanzaLaDespensa despensa r = all alcanza (listaDeCompras r)
  where alcanza (n, necesito) = case lookup n despensa of
                                  Nothing  -> False
                                  Just hay -> hay >= necesito
```

- **Ordenar antes de agrupar:** `groupBy` solo junta elementos **consecutivos**.
- El comparador de `sortBy` devuelve `Ordering` (`compare`), no `Bool`.
- `alcanzaLaDespensa` **usa `listaDeCompras`**: sin sumar los repetidos, la comparación da mal.
- El sentido es **lo que hay `>=` lo que se necesita** ("Al revés").
- `lookup` devuelve `Maybe`: si el ingrediente no está en la despensa, no alcanza.
- Se leen de derecha a izquierda: sacar los pares, ordenar por nombre, agrupar, sumar cada grupo.

## Si te toman uno parecido

- **Constructor con una función (como `Sustituto`):** en la función es un `if` sobre la subreceta original. En la demo aparecen dos lemas: uno para la condición (como LEMA-SABORES) y LEMA-IF con `h` estricta.
- **Propiedad `f . g n = (op n) . f`:** el planteo es siempre el mismo. Cambiá los nombres y copiá la estructura de esta demo.
- **Operación aritmética en el LD:** sección de operadores, y después conmutatividad o distributiva. Nombrá cada una.
- **Reescritura con un parámetro:** si el parámetro está fijo, va afuera del fold; si cambia, `flip (fold ...)` con el parámetro al final de las 4 lambdas.
- **Orden para rendir:** ej. 1 → 3 → 4 → 2 → 5. El código decide la nota. En la demo, primero planteo y caso base, que son los casilleros más fáciles.
