# Resolucion del usuario (transcripcion fiel)

Encabezado hoja 1/5: "Mateo Giuffra 1/5   19/11/2026" (fecha escrita por el usuario; las fotos son del 26/11). En rojo (profe), arriba a la derecha: "(D) (desaprobado)" [?].

Orden de lectura: fotos 01 a 09 (ver `fotos/`). Las manchas blancas son corrector del usuario; lo tapado se indica `[corrector]`.

## Ejercicio 1

### a) pesoTotal (foto 01)

```haskell
pesoTotal :: Receta -> Gramos
pesoTotal (Ingrediente n g ss) = g
pesoTotal (Sustituto f r1 r2) = if f (saboresDe r1)
                                then pesoTotal r1
                                else pesoTotal r2
pesoTotal (Mezcla [tachado] r1 r2) = pesoTotal r1 + pesoTotal r2
pesoTotal (Montaje r1 r2 r3) = pesoTotal r1 + pesoTotal r2
                             + pesoTotal r3
```

### b) escalarPorciones (fotos 01 y 02)

```haskell
escalarPorciones :: Int -> Receta -> Receta
escalarPorciones n (Ingrediente m g ss) = Ingrediente
                                          m (n*g) ss
escalarPorciones n (Sustituto f r1 r2) = Sustituto f
                                         (escalarPorciones n r1)
                                         (escalarPorciones n r2)
escalarPorciones n (Mezcla r1 r2) = Mezcla (escalarPorciones n r1)
                                           (escalarPorciones n r2)
escalarPorciones n (Montaje r1 r2 r3) = Montaje
                                         (escalarPorciones n r1)
                                         (escalarPorciones n r2)
                                         (escalarPorciones n r3)
```

### e) resolverSustituidos "rS" (foto 05)

```haskell
rS = resolverSustituidos
[corrector: una linea]
rS (Ingrediente n g ss) = Ingrediente n g ss
rS (Sustituto f r1 r2) = reemSust f (rS r1) (rS r2)   -- "(rS r1) (rS r2)" sobre corrector
rS (Mezcla r1 r2) = Mezcla (rS r1) (rS r2)
rS (Montaje r1 r2 r3) = Montaje (rS r1) (rS r2) (rS r3)

reemSust :: ([Sabor] -> Bool) -> Receta -> Receta -> Receta
reemSust f r1 r2 = if f (saboresDe r1)
                   then r1
                   else r2
```

### preMezclar "pM" (foto 05)

```haskell
pM = premezclar        -- [tachado] otra palabra debajo
pM (Ingrediente n g ss) = [tachado] Ingrediente n g ss
pM (Sustituto f r1 r2) = Sustituto f (pM r1) (pM r2)
pM (Mezcla r1 r2) = mezclar (pM r1) (pM r2)
pM (Montaje r1 r2 r3) = Montaje (pM r1) (pM r2) (pM r3)

mezclar :: Receta -> Receta -> Receta
mezclar (Ingrediente n1 g1 ss1) (Ingrediente n2 g2 ss2) =
    Ingrediente (n1 ++ " + " ++ n2) (g1 + g2) (ss1 ++ ss2)
mezclar r1 r2 = Mezcla r1 r2        -- "Mezcla" con un tachon rojo/negro [?]
```

### ingredientesDelNivel "IDN" (foto 06; titulo "IDN = ingredientesDelNivel")

```haskell
IDN n (Ingrediente no _ _) = esCeroE n [no]      -- parte izquierda sobre corrector [?]
IDN n (Sustituto f r1 r2) = esCeroE n (IDN (n-1) r1 ++
                                       IDN (n-1) r2)     -- fin de linea sobre corrector
IDN n (Mezcla r1 r2) = esCeroE n (IDN (n-1) r1 ++
                                  IDN (n-1) r2)
IDN n (Montaje r1 r2 r3) = esCeroE n (IDN (n-1) r1 ++
                                      IDN (n-1) r2 ++
                                      IDN (n-1) r3)
```
(Hay un "?" sobre la linea de Ingrediente.)

## Ejercicio 2: demostracion (fotos 02, 03, 04)

```
2) Por principio de extensionalidad, siendo r una Receta cualquiera:
   ¿para todo r. (pesoTotal . escalarPorciones n) r
                 =
                 ((*n) . pesoTotal) r  ?
   Por def de (.), es equivalente decir:
   ¿ pesoTotal (escalarPorciones n r) = (*n) (pesoTotal r) ?
   Por principio de induccion estructural sobre la estructura de
   r, planteo:

(CB) r = Ingrediente no g ss
   ¿ pesoTotal (escalarPorciones n (Ingrediente no g ss))
                 =
     (*n) (pesoTotal (Ingrediente no g ss)) ?

(CI1) r = Sustituto f r1 r2
   HI1) ¡ pesoTotal (escalarPorciones n r1)
                    =
          (*n) (pesoTotal r1) !
   HI2) ¡ pesoTotal (escalarPorciones n r2)
                    =
          (*n) (pesoTotal r2) !
   TI) ¿ pesoTotal (escalarPorciones n (Sustituto f r1 r2))
                    =
         (*n) (pesoTotal (Sustituto f r1 r2)) ?

(CI2) r = Mezcla r1 r2
   HI1) ¡ pesoTotal (escalarPorciones n r1) = (*n) (pesoTotal r1) !
   HI2) ¡ pesoTotal (escalarPorciones n r2) = (*n) (pesoTotal r2) !
   TI) ¿ pesoTotal (escalarPorciones n (Mezcla r1 r2))
                    =
         (*n) (pesoTotal (Mezcla r1 r2)) ?

(CI3) r = Montaje r1 r2 r3
   HI1) ¡ pesoTotal (escalarPorciones n r1) = (*n) (pesoTotal r1) !
   HI2) ¡ pesoTotal (escalarPorciones n r2) = (*n) (pesoTotal r2) !
   HI3) ¡ pesoTotal (escalarPorciones n r3) = (*n) (pesoTotal r3) !
   TI) ¿ ... ?     [solo "TI" y un "¿" sueltos, sin tesis desarrollada]
```

Desarrollo de los casos (foto 03 y 04):

```
(CB)
LI)  pesoTotal (escalarPorciones n (Ingrediente no g ss))
     =                                    escalarPorciones.1
     pesoTotal (Ingrediente no (n*g) ss)
     =                                    pesoTotal.1
     n*g

LD)  (*n) (pesoTotal (Ingrediente no g ss))
     =                                    pesoTotal.1
     (*n) g
     =                                    (*)
     n * g

Vale para este caso.

(CI1)
LI)  pesoTotal (escalarPorciones n (Sustituto f r1 r2))
     =                                    escalarPorciones.2
     pesoTotal (Sustituto f (escalarPorciones n r1)
                            (escalarPorciones n r2))
     =                                    pesoTotal.2
     pesoTotal (escalarPorciones n r1) + pesoTotal (escalarPorciones n r2)
     =                                    HI1, HI2
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2)

LD)  (*n) (pesoTotal (Sustituto f r1 r2))
     =                                    pesoTotal.2
     (*n) ((pesoTotal r1) + (pesoTotal r2))
     =                                    [tachado] (*) / aritm. [?]
     [renglon tachado ilegible]
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2)

Vale para este caso.

(CI2)
LI)  pesoTotal (escalarPorciones n (Mezcla r1 r2))
     =                                    escalarPorciones.3
     pesoTotal (Mezcla (escalarPorciones n r1)
                       (escalarPorciones n r2))
     =                                    pesoTotal.3
     pesoTotal (escalarPorciones n r1)
     +
     pesoTotal (escalarPorciones n r2)
     =                                    HI1, HI2
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2)

LD)  (*n) (pesoTotal (Mezcla r1 r2))
     =                                    pesoTotal.3
     (*n) (pesoTotal r1 + pesoTotal r2)
     =                                    arit
     (*n) (pesoTotal r1) + (*n) (pesoTotal r2)

Vale para este caso.
La propiedad vale.
```
El caso CI3 (Montaje) no tiene LI/LD desarrollados en las fotos. Las justificaciones del usuario en las lineas de CI1/CI2 se leen como "pesoTotal.2", "escalarPorciones.2/.3", "pesoTotal.3" (indices de ecuacion; algunos [?]).

## Ejercicio 3 (fotos 06 y 07)

```haskell
foldRec :: (Nombre -> Gramos -> [Sabor] -> b) -> (([Sabor] -> Bool)
          -> b -> b -> b) -> (b -> b -> b) -> (b -> b -> b -> b) -> Receta -> b

foldRec I S mz mj (Ingrediente n g ss) = I n g ss
foldRec I S mz mj (Sustituto f r1 r2) =
   S f (foldRec I S mz mj r1) (foldRec I S mz mj r2)
foldRec I S mz mj (Mezcla r1 r2) =
   mz (foldRec I S mz mj r1) (foldRec I S mz mj r2)
foldRec I S mz mj (Montaje r1 r2 r3) =
   mj (foldRec I S mz mj r1)
      (foldRec I S mz mj r2)
      (foldRec I S mz mj r3)
```
(En la foto 06 la ultima linea del tipo muestra `-> Receta -> b`; el renglon de Sustituto tiene una zona de corrector en el lado derecho. Nombres `mz`/`mj` [?].)

```haskell
recRec :: (Nombre -> Gramos -> [Sabor] -> b) -> (([Sabor] -> Bool)
          -> Receta -> b -> Receta -> b -> b) -> (Receta -> b -> Receta -> b -> b)
          -> (Receta -> b -> Receta -> b -> Receta -> b -> b) -> Receta -> b

recRec I S mz mj (Ingrediente n g ss) = I n g ss
recRec I S mz mj (Sustituto f r1 r2) =
   S f r1 (recRec I S mz mj r1)
      r2 (recRec I S mz mj r2)
recRec I S mz mj (Mezcla r1 r2) =
   mz r1 (recRec I S mz mj r1)
      r2 (recRec I S mz mj r2)
recRec I S mz mj (Montaje r1 r2 r3) =
   mj r1 (recRec I S mz mj r1)
      r2 (recRec I S mz mj r2)
      r3 (recRec I S mz mj r3)
```
(Tipo de `recRec` transcripto aproximadamente [?].)

## Ejercicio 4: reescritura con esquemas (fotos 07 y 08)

```haskell
4) pesoTotal = recRec (\n g s -> g)
       (\f r1 rs1 r2 rs2 -> if f (saboresDe r1)
                            then rs1
                            else rs2)
       (\_ rs1 _ rs2 -> rs1 + rs2)
       (\_ rs1 _ rs2 _ rs3 -> rs1 + rs2 + rs3)
```

```haskell
[tachado: escalarPorciones = foldRec (\n g s -> ]
escalarPorciones = flip (foldRec (\no g s -> Ingrediente
                                             no (g*n) s)
                         [corrector]
                         Sustituto
                         Mezcla
                         Montaje)
```
(En la foto 07 el lambda es `(\no g s n -> Ingrediente no (g*n) s)` [?]: se lee "\nog sn" junto a "Ingrediente no (g*n) s".)

```haskell
IDN = flip (recRec (\no g ss -> esCeroE n [no])
         (\f r1 rs1 r2 rs2 n -> esCeroE n (rs1 (n-1) ++ rs2 (n-1)))
         [corrector]
         (\_ rs1 _ rs2 n -> esCeroE n (rs1 (n-1) ++
                                       rs2 (n-1)))
         (\_ rs1 _ rs2 _ rs3 n -> esCeroE n
                        (rs1 (n-1) ++
                         rs2 (n-1) ++
                         rs3 (n-1))))
```
(Foto 08, arriba. El primer lambda se lee `(\no g ss n -> esCeroE n [no])` [?]; parte de la 2a linea esta sobre corrector.)

```haskell
pM = foldRec Ingrediente Sustituto mezclar Montaje
rS = foldRec Ingrediente reemSust Mezclar Montaje
```
(`Mezclar` escrito con mayuscula inicial [?].)

## Ejercicio 5 (fotos 08 y 09)

```haskell
5) alcanzaLaDespensa = flip (foldRec
        (\n g ss ngs -> case lookup n ngs of
                         Nothing -> False
                         Just v -> g >= v)
        (\f r1 r2 ngs -> r1 ngs && r2 ngs)     -- parte sobre corrector
        (\_ r1 r2 ngs -> r1 ngs && r2 ngs)     -- inicio sobre corrector
        (\r1 r2 r3 ngs -> r1 ngs && r2 ngs      -- medio sobre corrector
                           && r3 ngs))
```

```haskell
listaDeCompras = foldRec (\n g _ -> [(n, g)])
    (\f r1 r2 -> mr r1 r2)
    (mr)                          -- tachon sobre el parentesis de apertura
    (\r1 r2 r3 -> mr r1 (mr r2 r3))

[linea tachada ilegible con "map ... flip ... add"]
mr :: [(Nombre, Gramos)] -> [(Nombre, Gramos)] -> [(Nombre, Gramos)]
mr = foldr (\(n,g) rs xs -> add n g xs) []

add :: Nombre -> Gramos -> [(Nombre, Gramos)] -> [(Nombre, Gramos)]
add n g xs = case lookup n xs of
    Nothing -> addInOrder (n, g) xs
    Just v -> map (:) (\(n',g') ->
                  if n == n'
                  then (n', g + v)
                  else (n', g')) xs

[tachado: addInOrder :: (Nombre, Gramos) -> ...]
addInOrder x xs = sortBy (\(n,_) (n2,_) -> n < n2) (x:xs)
addInOrder :: (Nombre, Gramos) -> [(Nombre, Gramos)]
          -> [(Nombre, Gramos)]
```
(`g + v` aparece con un garabato [?]; en `mr` la lambda es `(\(n,g) rs xs -> add n g xs)`, con "rs" mal legible [?].)
