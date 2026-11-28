# SOLUCIONES - NO ABRIR ANTES DE INTENTAR

> **Spoiler completo.** Intentá primero `01-enunciado-propuesto.md`. Es una solución propia, no la oficial, sobre un enunciado reconstruido.

&nbsp;

&nbsp;

&nbsp;

## Ejercicio 1

```haskell
pesoTotal :: Receta -> Gramos
pesoTotal (Ingrediente _ g _)  = g                                  -- pesoTotal.1
pesoTotal (Sustituto f r1 r2)  = if f (saboresDe r1) then pesoTotal r1
                                                     else pesoTotal r2  -- pesoTotal.2
pesoTotal (Mezcla r1 r2)       = pesoTotal r1 + pesoTotal r2        -- pesoTotal.3
pesoTotal (Montaje r1 r2 r3)   = pesoTotal r1 + pesoTotal r2 + pesoTotal r3  -- pesoTotal.4

escalarPorciones :: Int -> Receta -> Receta
escalarPorciones n (Ingrediente m g ss) = Ingrediente m (n * g) ss  -- escalarPorciones.1
escalarPorciones n (Sustituto f r1 r2)  =
  Sustituto f (escalarPorciones n r1) (escalarPorciones n r2)       -- escalarPorciones.2
escalarPorciones n (Mezcla r1 r2)       =
  Mezcla (escalarPorciones n r1) (escalarPorciones n r2)            -- escalarPorciones.3
escalarPorciones n (Montaje r1 r2 r3)   =
  Montaje (escalarPorciones n r1) (escalarPorciones n r2)
          (escalarPorciones n r3)                                   -- escalarPorciones.4

ingredientesDelNivel :: Int -> Receta -> [Nombre]
ingredientesDelNivel n (Ingrediente m _ _) = if n == 0 then [m] else []
ingredientesDelNivel n (Sustituto _ r1 r2) =
  ingredientesDelNivel (n-1) r1 ++ ingredientesDelNivel (n-1) r2
ingredientesDelNivel n (Mezcla r1 r2)      =
  ingredientesDelNivel (n-1) r1 ++ ingredientesDelNivel (n-1) r2
ingredientesDelNivel n (Montaje r1 r2 r3)  =
  ingredientesDelNivel (n-1) r1 ++ ingredientesDelNivel (n-1) r2
                                ++ ingredientesDelNivel (n-1) r3

juntar :: Receta -> Receta -> Receta
juntar (Ingrediente n1 g1 ss1) (Ingrediente n2 g2 ss2) =
  Ingrediente (n1 ++ " + " ++ n2) (g1 + g2) (ss1 ++ ss2)
juntar r1 r2 = Mezcla r1 r2

preMezclar :: Receta -> Receta
preMezclar (Ingrediente n g ss) = Ingrediente n g ss
preMezclar (Sustituto f r1 r2)  = Sustituto f (preMezclar r1) (preMezclar r2)
preMezclar (Mezcla r1 r2)       = juntar (preMezclar r1) (preMezclar r2)
preMezclar (Montaje r1 r2 r3)   =
  Montaje (preMezclar r1) (preMezclar r2) (preMezclar r3)

resolverSustitutos :: Receta -> Receta
resolverSustitutos (Ingrediente n g ss) = Ingrediente n g ss
resolverSustitutos (Sustituto f r1 r2)  =
  if f (saboresDe r1) then resolverSustitutos r1      -- r1 original en la condición
                      else resolverSustitutos r2
resolverSustitutos (Mezcla r1 r2)       =
  Mezcla (resolverSustitutos r1) (resolverSustitutos r2)
resolverSustitutos (Montaje r1 r2 r3)   =
  Montaje (resolverSustitutos r1) (resolverSustitutos r2) (resolverSustitutos r3)
```

## Ejercicio 2 - Demostración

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
  TI) ¿ pesoTotal (escalarPorciones n (Ingrediente m g ss))
      = (*n) (pesoTotal (Ingrediente m g ss)) ?

casoInductivo1) r = Sustituto f r1 r2
  HI1) ¡ pesoTotal (escalarPorciones n r1) = (*n) (pesoTotal r1) !
  HI2) ¡ pesoTotal (escalarPorciones n r2) = (*n) (pesoTotal r2) !
  TI)  ¿ pesoTotal (escalarPorciones n (Sustituto f r1 r2))
       = (*n) (pesoTotal (Sustituto f r1 r2)) ?

casoInductivo2) r = Mezcla r1 r2
  HI1) ¡ pesoTotal (escalarPorciones n r1) = (*n) (pesoTotal r1) !
  HI2) ¡ pesoTotal (escalarPorciones n r2) = (*n) (pesoTotal r2) !
  TI)  ¿ pesoTotal (escalarPorciones n (Mezcla r1 r2))
       = (*n) (pesoTotal (Mezcla r1 r2)) ?

casoInductivo3) r = Montaje r1 r2 r3
  HI1) ¡ pesoTotal (escalarPorciones n r1) = (*n) (pesoTotal r1) !
  HI2) ¡ pesoTotal (escalarPorciones n r2) = (*n) (pesoTotal r2) !
  HI3) ¡ pesoTotal (escalarPorciones n r3) = (*n) (pesoTotal r3) !
  TI)  ¿ pesoTotal (escalarPorciones n (Montaje r1 r2 r3))
       = (*n) (pesoTotal (Montaje r1 r2 r3)) ?

DEMO:

casoBase)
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

casoInductivo1)
LI)  pesoTotal (escalarPorciones n (Sustituto f r1 r2))
=                                                      -- escalarPorciones.2
     pesoTotal (Sustituto f (escalarPorciones n r1) (escalarPorciones n r2))
=                                                      -- pesoTotal.2
     if f (saboresDe (escalarPorciones n r1))
       then pesoTotal (escalarPorciones n r1)
       else pesoTotal (escalarPorciones n r2)
=                                                      -- LEMA-SABORES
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
=                                                      -- LEMA-IF, h <- (*n)
     if f (saboresDe r1)
       then (*n) (pesoTotal r1)
       else (*n) (pesoTotal r2)
VALE ESTE CASO

casoInductivo2)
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
=                                                      -- sección de operadores, en ambos sumandos
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2)
VALE ESTE CASO

casoInductivo3)
LI)  pesoTotal (escalarPorciones n (Montaje r1 r2 r3))
=                                                      -- escalarPorciones.4
     pesoTotal (Montaje (escalarPorciones n r1) (escalarPorciones n r2)
                        (escalarPorciones n r3))
=                                                      -- pesoTotal.4
     pesoTotal (escalarPorciones n r1) + pesoTotal (escalarPorciones n r2)
       + pesoTotal (escalarPorciones n r3)
=                                                      -- HI1
     (*n) (pesoTotal r1) + pesoTotal (escalarPorciones n r2)
       + pesoTotal (escalarPorciones n r3)
=                                                      -- HI2
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2)
       + pesoTotal (escalarPorciones n r3)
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
=                                                      -- sección de operadores, en los tres sumandos
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2) + (*n) (pesoTotal r3)
VALE ESTE CASO

La propiedad vale (con los lemas que siguen).


LEMA-SABORES
¿ para todo n. para todo r. saboresDe (escalarPorciones n r) = saboresDe r ?
DEM:
Sea r :: Receta, n :: Int.
Por principio de inducción estructural, sobre la estructura de r.

casoBase) r = Ingrediente m g ss
  TI) ¿ saboresDe (escalarPorciones n (Ingrediente m g ss))
      = saboresDe (Ingrediente m g ss) ?
casoInductivo1) r = Sustituto f r1 r2
  HI1) ¡ saboresDe (escalarPorciones n r1) = saboresDe r1 !
  HI2) ¡ saboresDe (escalarPorciones n r2) = saboresDe r2 !
  TI)  ¿ saboresDe (escalarPorciones n (Sustituto f r1 r2))
       = saboresDe (Sustituto f r1 r2) ?
casoInductivo2) r = Mezcla r1 r2
  HI1) ¡ saboresDe (escalarPorciones n r1) = saboresDe r1 !
  HI2) ¡ saboresDe (escalarPorciones n r2) = saboresDe r2 !
  TI)  ¿ saboresDe (escalarPorciones n (Mezcla r1 r2))
       = saboresDe (Mezcla r1 r2) ?
casoInductivo3) r = Montaje r1 r2 r3
  HI1) ¡ saboresDe (escalarPorciones n r1) = saboresDe r1 !
  HI2) ¡ saboresDe (escalarPorciones n r2) = saboresDe r2 !
  HI3) ¡ saboresDe (escalarPorciones n r3) = saboresDe r3 !
  TI)  ¿ saboresDe (escalarPorciones n (Montaje r1 r2 r3))
       = saboresDe (Montaje r1 r2 r3) ?

DEMO:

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
     saboresDe (Montaje (escalarPorciones n r1) (escalarPorciones n r2)
                        (escalarPorciones n r3))
=                                                      -- saboresDe.4
     saboresDe (escalarPorciones n r1) ++ saboresDe (escalarPorciones n r2)
       ++ saboresDe (escalarPorciones n r3)
=                                                      -- HI1
     saboresDe r1 ++ saboresDe (escalarPorciones n r2)
       ++ saboresDe (escalarPorciones n r3)
=                                                      -- HI2
     saboresDe r1 ++ saboresDe r2 ++ saboresDe (escalarPorciones n r3)
=                                                      -- HI3
     saboresDe r1 ++ saboresDe r2 ++ saboresDe r3
LD)  saboresDe (Montaje r1 r2 r3)
=                                                      -- saboresDe.4
     saboresDe r1 ++ saboresDe r2 ++ saboresDe r3
VALE ESTE CASO
La propiedad vale.


LEMA-IF
¿ para todo h. para todo c. para todo x. para todo y. h (if c then x else y) = if c then h x else h y ?
DEM:
Sean h :: a -> b, c :: Bool, x :: a, y :: a.
Por análisis de casos sobre c.
(Acá c = f (saboresDe r1), con f total y r1 finita: no es ⊥.
 Si c pudiera ser ⊥, haría falta que h sea estricta; (*n) lo es.)

caso1) c = True
LI)  h (if True then x else y)
=                                                      -- if.True
     h x
LD)  if True then h x else h y
=                                                      -- if.True
     h x
VALE ESTE CASO

caso2) c = False
LI)  h (if False then x else y)
=                                                      -- if.False
     h y
LD)  if False then h x else h y
=                                                      -- if.False
     h y
VALE ESTE CASO
La propiedad vale.
```

### Variante, si `saboresDe.2` mirara la condición

Si el enunciado diera `saboresDe (Sustituto f r1 r2) = if f (saboresDe r1) then saboresDe r1 else saboresDe r2`, solo cambia el `casoInductivo1` del LEMA-SABORES:

```
LI)  saboresDe (escalarPorciones n (Sustituto f r1 r2))
=                                                      -- escalarPorciones.2
     saboresDe (Sustituto f (escalarPorciones n r1) (escalarPorciones n r2))
=                                                      -- saboresDe.2
     if f (saboresDe (escalarPorciones n r1))
       then saboresDe (escalarPorciones n r1)
       else saboresDe (escalarPorciones n r2)
=                                                      -- HI1, en la condición y en el then
     if f (saboresDe r1) then saboresDe r1 else saboresDe (escalarPorciones n r2)
=                                                      -- HI2
     if f (saboresDe r1) then saboresDe r1 else saboresDe r2
LD)  saboresDe (Sustituto f r1 r2)
=                                                      -- saboresDe.2
     if f (saboresDe r1) then saboresDe r1 else saboresDe r2
VALE ESTE CASO
```

## Ejercicio 3

```haskell
foldReceta :: (Nombre -> Gramos -> [Sabor] -> b)
           -> (([Sabor] -> Bool) -> b -> b -> b)
           -> (b -> b -> b)
           -> (b -> b -> b -> b)
           -> Receta -> b
foldReceta fi fs fz fm r =
  let rec = foldReceta fi fs fz fm
  in case r of
       Ingrediente n g ss -> fi n g ss
       Sustituto f r1 r2  -> fs f (rec r1) (rec r2)
       Mezcla r1 r2       -> fz (rec r1) (rec r2)
       Montaje r1 r2 r3   -> fm (rec r1) (rec r2) (rec r3)

recReceta :: (Nombre -> Gramos -> [Sabor] -> b)
          -> (([Sabor] -> Bool) -> Receta -> b -> Receta -> b -> b)
          -> (Receta -> b -> Receta -> b -> b)
          -> (Receta -> b -> Receta -> b -> Receta -> b -> b)
          -> Receta -> b
recReceta fi fs fz fm r =
  let rec = recReceta fi fs fz fm
  in case r of
       Ingrediente n g ss -> fi n g ss
       Sustituto f r1 r2  -> fs f r1 (rec r1) r2 (rec r2)
       Mezcla r1 r2       -> fz r1 (rec r1) r2 (rec r2)
       Montaje r1 r2 r3   -> fm r1 (rec r1) r2 (rec r2) r3 (rec r3)
```

## Ejercicio 4

Los nombres terminan en `'` solo para poder compilar junto a las versiones explícitas.

```haskell
pesoTotal' :: Receta -> Gramos
pesoTotal' = recReceta
  (\_ g _ -> g)
  (\f r1 g1 _ g2 -> if f (saboresDe r1) then g1 else g2)
  (\_ g1 _ g2 -> g1 + g2)
  (\_ g1 _ g2 _ g3 -> g1 + g2 + g3)

escalarPorciones' :: Int -> Receta -> Receta
escalarPorciones' n =
  foldReceta (\m g ss -> Ingrediente m (n * g) ss) Sustituto Mezcla Montaje

ingredientesDelNivel' :: Int -> Receta -> [Nombre]
ingredientesDelNivel' = flip (foldReceta
  (\m _ _ n -> if n == 0 then [m] else [])
  (\_ h1 h2 n -> h1 (n-1) ++ h2 (n-1))
  (\h1 h2 n -> h1 (n-1) ++ h2 (n-1))
  (\h1 h2 h3 n -> h1 (n-1) ++ h2 (n-1) ++ h3 (n-1)))

preMezclar' :: Receta -> Receta
preMezclar' = foldReceta Ingrediente Sustituto juntar Montaje

resolverSustitutos' :: Receta -> Receta
resolverSustitutos' = recReceta
  Ingrediente
  (\f r1 s1 _ s2 -> if f (saboresDe r1) then s1 else s2)
  (\_ s1 _ s2 -> Mezcla s1 s2)
  (\_ s1 _ s2 _ s3 -> Montaje s1 s2 s3)
```

## Ejercicio 5

Requiere `import Data.List (sortBy, groupBy)`.

```haskell
ingredientes :: Receta -> [(Nombre, Gramos)]      -- sobre recetas sin Sustituto
ingredientes = foldReceta
  (\n g _ -> [(n, g)])
  (\_ xs _ -> xs)
  (++)
  (\xs ys zs -> xs ++ ys ++ zs)

sumarGrupo :: [(Nombre, Gramos)] -> (Nombre, Gramos)
sumarGrupo g = (fst (head g), sum (map snd g))    -- groupBy no da grupos vacíos

listaDeCompras :: Receta -> [(Nombre, Gramos)]
listaDeCompras =
    map sumarGrupo
  . groupBy (\x y -> fst x == fst y)
  . sortBy (\x y -> compare (fst x) (fst y))
  . ingredientes
  . resolverSustitutos

-- supone que la despensa no repite nombres
alcanzaLaDespensa :: [(Nombre, Gramos)] -> Receta -> Bool
alcanzaLaDespensa despensa = all alcanza . listaDeCompras
  where alcanza (n, necesario) = case lookup n despensa of
          Nothing  -> False
          Just hay -> hay >= necesario
```
