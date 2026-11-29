# Programación Funcional - Parcial de práctica - La Mudanza

Libro abierto. Se pueden usar funciones y propiedades vistas en clase citando su origen (`map`, `(++)`, `fmap`, `maybe`, etc.); lo demás se define o se demuestra.

## Base para copiar

Me llamo Tomi y soy el del medio, así que me tocó armar el flete. Nos mudamos de Lanús a Bernal y mamá decidió que todo lo de la casa entra en un solo viaje. Para que no se pierda nada, voy anotando la **mudanza** en el tipo `Mudanza`.

Una mudanza puede ser una **cosa** suelta (la tele, el colchón), con su peso en kilos. Puede ser una **caja** de cartón cerrada, con un **rótulo** escrito con fibrón ("COCINA", "VARIOS"). El cartón no pesa nada y adentro hay otra mudanza. Puede ser una **pila**: `Pila abajo arriba` apoya la segunda mudanza sobre la primera. O puede ser algo **frágil**: la abuela le pegó carteles a lo delicado, y cada cartel dice cuántos kilos aguanta tener **encima**. Como es la abuela, la condición puede ser cualquier cosa ("solo si lo que tiene encima pesa un número par de kilos").

El **peso encima** se reparte así. A toda la mudanza se le apoyan encima los kilos que el flete cargue arriba. En una pila, lo de arriba recibe el mismo peso encima que la pila entera, y lo de abajo recibe eso más el peso de lo de arriba. Una caja le pasa a su contenido el mismo peso que recibe. Si el peso encima de algo frágil cumple la condición del cartel, lo de adentro recibe ese mismo peso y viaja bien, aunque adentro puede haber otros carteles. Si no la cumple, **todo lo que tiene adentro se rompe**. Lo roto sigue pesando lo mismo: los pedazos viajan igual, en la misma caja.

```haskell
type Objeto = String
type Kilos  = Int
type Rotulo = String

data Mudanza = Cosa Objeto Kilos                -- un objeto suelto, con su peso
             | Caja Rotulo Mudanza              -- una caja cerrada con un rótulo; el cartón no pesa
             | Fragil (Kilos -> Bool) Mudanza   -- lo de adentro aguanta si el peso que tiene encima cumple la condición
             | Pila Mudanza Mudanza             -- Pila abajo arriba

instance Show Mudanza where
  showsPrec d m = showParen (d > 10) (showString (texto m))
    where texto (Cosa o k)   = "Cosa " ++ show o ++ " " ++ show k
          texto (Caja r x)   = "Caja " ++ show r ++ " " ++ showsPrec 11 x ""
          texto (Fragil _ x) = "Fragil <fun> " ++ showsPrec 11 x ""
          texto (Pila x y)   = "Pila " ++ showsPrec 11 x "" ++ " " ++ showsPrec 11 y ""

-- funciones ya dadas
pesoTotal :: Mudanza -> Kilos
pesoTotal (Cosa _ k)   = k                              -- pesoTotal.1
pesoTotal (Caja _ m)   = pesoTotal m                    -- pesoTotal.2
pesoTotal (Fragil _ m) = pesoTotal m                    -- pesoTotal.3
pesoTotal (Pila m1 m2) = pesoTotal m1 + pesoTotal m2    -- pesoTotal.4

objetos :: Mudanza -> [Objeto]
objetos (Cosa o _)   = [o]                              -- objetos.1
objetos (Caja _ m)   = objetos m                        -- objetos.2
objetos (Fragil _ m) = objetos m                        -- objetos.3
objetos (Pila m1 m2) = objetos m1 ++ objetos m2         -- objetos.4

-- lo que ya está anotado
cocina :: Mudanza
cocina = Caja "COCINA" (Pila (Cosa "ollas" 6) (Fragil (<= 2) (Cosa "copas" 1)))

dormitorio :: Mudanza
dormitorio = Caja "DORMI" (Pila (Cosa "colchon" 12) (Caja "VARIOS" (Cosa "lampara" 3)))

flete :: Mudanza
flete = Pila (Fragil (< 20) (Pila (Cosa "tele" 10) cocina)) dormitorio

jarronDeLaAbuela :: Mudanza
jarronDeLaAbuela = Fragil even (Pila (Fragil (> 0) (Cosa "jarron" 4)) (Cosa "tapiz" 1))
```

`pesoTotal flete` es 32. En `flete`, el dormitorio (15 kilos) va arriba de todo. Así, aunque el flete no cargue nada más, al cartel `(< 20)` le llegan 15 kilos encima, y a las copas también.

## Ejercicio 1 - Recursión explícita

Definir por recursión explícita las siguientes funciones.

**a)** `rotos`, que dado el peso que se le apoya encima a toda la mudanza, describe los objetos que se rompen, en el mismo orden en que los lista `objetos`.
- `rotos 0 flete = ["copas"]`
- `rotos 5 flete = ["tele","ollas","copas"]`
- `rotos 0 cocina = []`
- `rotos 1 jarronDeLaAbuela = ["jarron","tapiz"]`
- `rotos 0 (Fragil (> 0) (Cosa "jarron" 4)) = ["jarron"]`
- `rotos 0 (Pila (Fragil (< 5) (Cosa "vidrio" 1)) (Cosa "ladrillo" 10)) = ["vidrio"]`

```haskell
rotos :: Kilos -> Mudanza -> [Objeto]
rotos = undefined
```

**b)** `queLlega`, que dado el peso que se le apoya encima a toda la mudanza, describe lo que llega a Bernal después de tirar lo roto. Una caja que queda vacía se tira, y una pila a la que no le queda una de sus partes queda solo con la otra. Lo que llega conserva sus cajas y sus carteles. Describe `Nothing` si no llega nada.
- `fmap objetos (queLlega 0 flete) = Just ["tele","ollas","colchon","lampara"]`
- `queLlega 5 flete` muestra `Just (Caja "DORMI" (Pila (Cosa "colchon" 12) (Caja "VARIOS" (Cosa "lampara" 3))))`
- `queLlega 3 cocina` muestra `Just (Caja "COCINA" (Cosa "ollas" 6))`
- `queLlega 1 jarronDeLaAbuela` muestra `Nothing`
- `queLlega 0 (Pila (Fragil (< 20) (Cosa "espejo" 5)) (Fragil (const False) (Cosa "vajilla" 30)))` muestra `Nothing`

```haskell
queLlega :: Kilos -> Mudanza -> Maybe Mudanza
queLlega = undefined
```

**c)** `dondeEsta`, que dado un objeto describe los rótulos de las cajas que hay que abrir para llegar a él, de afuera hacia adentro. Si hay más de un objeto con ese nombre, se busca el primero en el orden de `objetos`. Describe `Nothing` si el objeto no está.
- `dondeEsta "lampara" flete = Just ["DORMI","VARIOS"]`
- `dondeEsta "copas" flete = Just ["COCINA"]`
- `dondeEsta "tele" flete = Just []`
- `dondeEsta "sofa" flete = Nothing`

```haskell
dondeEsta :: Objeto -> Mudanza -> Maybe [Rotulo]
dondeEsta = undefined
```

**d)** `encajonar`, que dado un rótulo describe la mudanza en la que cada objeto que no estaba dentro de ninguna caja queda en una caja propia con ese rótulo. Lo que ya estaba en una caja no se toca.
- `encajonar "LIVING" flete` muestra `Pila (Fragil <fun> (Pila (Caja "LIVING" (Cosa "tele" 10)) (Caja "COCINA" (Pila (Cosa "ollas" 6) (Fragil <fun> (Cosa "copas" 1)))))) (Caja "DORMI" (Pila (Cosa "colchon" 12) (Caja "VARIOS" (Cosa "lampara" 3))))`
- `encajonar "ABU" jarronDeLaAbuela` muestra `Fragil <fun> (Pila (Fragil <fun> (Caja "ABU" (Cosa "jarron" 4))) (Caja "ABU" (Cosa "tapiz" 1)))`
- `encajonar "LIVING" cocina` muestra lo mismo que `cocina`
- `dondeEsta "tele" (encajonar "LIVING" flete) = Just ["LIVING"]`

```haskell
encajonar :: Rotulo -> Mudanza -> Mudanza
encajonar = undefined
```

## Ejercicio 2 - Demostración

Demostrar la siguiente propiedad.

```
¿ para todo r. para todo e. rotos e . encajonar r = rotos e ?
```

## Ejercicio 3 - Esquemas

Dar los tipos y escribir los esquemas de recursión estructural y primitiva para `Mudanza`.

```haskell
foldMudanza = undefined
```

```haskell
recMudanza = undefined
```

## Ejercicio 4 - Reescritura

Escribir versiones de todas las funciones del Ejercicio 1 utilizando esquemas, sin usar recursión explícita en ninguna función diferente de los esquemas.

```haskell
rotos' :: Kilos -> Mudanza -> [Objeto]
rotos' = undefined

queLlega' :: Kilos -> Mudanza -> Maybe Mudanza
queLlega' = undefined

dondeEsta' :: Objeto -> Mudanza -> Maybe [Rotulo]
dondeEsta' = undefined

encajonar' :: Rotulo -> Mudanza -> Mudanza
encajonar' = undefined
```

## Pruebas

```haskell
main :: IO ()
main = do
  print (rotos 0 flete)                                 -- ["copas"]
  print (rotos 5 flete)                                 -- ["tele","ollas","copas"]
  print (rotos 0 cocina)                                -- []
  print (rotos 1 jarronDeLaAbuela)                      -- ["jarron","tapiz"]
  print (rotos 0 (Fragil (> 0) (Cosa "jarron" 4)))      -- ["jarron"]
  print (rotos 0 (Pila (Fragil (< 5) (Cosa "vidrio" 1)) (Cosa "ladrillo" 10)))   -- ["vidrio"]
  print (fmap objetos (queLlega 0 flete))               -- Just ["tele","ollas","colchon","lampara"]
  print (queLlega 5 flete)
    -- Just (Caja "DORMI" (Pila (Cosa "colchon" 12) (Caja "VARIOS" (Cosa "lampara" 3))))
  print (queLlega 3 cocina)                             -- Just (Caja "COCINA" (Cosa "ollas" 6))
  print (queLlega 1 jarronDeLaAbuela)                   -- Nothing
  print (queLlega 0 (Pila (Fragil (< 20) (Cosa "espejo" 5)) (Fragil (const False) (Cosa "vajilla" 30))))
    -- Nothing
  print (dondeEsta "lampara" flete)                     -- Just ["DORMI","VARIOS"]
  print (dondeEsta "copas" flete)                       -- Just ["COCINA"]
  print (dondeEsta "tele" flete)                        -- Just []
  print (dondeEsta "sofa" flete)                        -- Nothing
  print (encajonar "LIVING" flete)
    -- Pila (Fragil <fun> (Pila (Caja "LIVING" (Cosa "tele" 10)) (Caja "COCINA" (Pila (Cosa "ollas" 6) (Fragil <fun> (Cosa "copas" 1)))))) (Caja "DORMI" (Pila (Cosa "colchon" 12) (Caja "VARIOS" (Cosa "lampara" 3))))
  print (encajonar "ABU" jarronDeLaAbuela)
    -- Fragil <fun> (Pila (Fragil <fun> (Caja "ABU" (Cosa "jarron" 4))) (Caja "ABU" (Cosa "tapiz" 1)))
  print (show (encajonar "LIVING" cocina) == show cocina)   -- True
  print (dondeEsta "tele" (encajonar "LIVING" flete))   -- Just ["LIVING"]
  -- reescrituras = definiciones explícitas
  let ms = [cocina, dormitorio, flete, jarronDeLaAbuela, encajonar "LIVING" flete]
  print (and [ rotos' e m == rotos e m
               && show (queLlega' e m) == show (queLlega e m)
               && show (encajonar' "X" m) == show (encajonar "X" m)
             | m <- ms, e <- [0 .. 25] ])                -- True
  print (and [ dondeEsta' o m == dondeEsta o m
             | m <- ms, o <- ["tele", "copas", "lampara", "jarron", "sofa"] ])   -- True
  -- propiedad del Ejercicio 2 sobre ejemplos
  print (and [ rotos e (encajonar r m) == rotos e m
             | m <- ms, r <- ["X"], e <- [0 .. 25] ])    -- True
```
