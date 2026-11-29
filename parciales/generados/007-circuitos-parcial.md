# Programación Funcional - Parcial de práctica - Kit Pequeño Electricista

Libro abierto. Se pueden usar funciones y propiedades vistas en clase citando su origen (`map`, `filter`, `(++)`, `(&&)`, `(||)`, etc.); lo demás se define o se demuestra.

## Base para copiar

**KIT PEQUEÑO ELECTRICISTA, modelo 3B. Instructivo para el docente.**

1. Cada alumno arma un **circuito** con las piezas del kit y lo conecta a la pila por sus dos extremos. El circuito se representa con el tipo `Circuito a`, donde `a` es la etiqueta de cada lámpara: un color, un número o lo que el docente prefiera.
2. Piezas. Una **lámpara** deja pasar la corriente, y se prende si la corriente la atraviesa. Un **corte** (cable cortado) no deja pasar nada. Dos circuitos en **serie** se conectan uno a continuación del otro: la corriente circula solo si los dos la dejan pasar, y si uno no la deja pasar, no circula por **ninguno** de los dos. Dos circuitos en **paralelo** se conectan lado a lado: la corriente pasa si al menos uno la deja pasar, y cada rama que deja pasar prende sus lámparas sin importar lo que pase en la otra.
3. Se dice que un circuito **conduce** si deja pasar la corriente de un extremo al otro.
4. Para ubicar una pieza se da un **camino**: en cada serie o paralelo se indica si se entra por la primera o por la segunda parte, en ese orden de afuera hacia adentro.
5. ADVERTENCIA: las lámparas quemadas se comportan exactamente como un corte.

```haskell
data Circuito a = Lampara a                          -- deja pasar la corriente; se prende si la atraviesa
                | Corte                              -- no deja pasar nada
                | Serie (Circuito a) (Circuito a)    -- uno a continuación del otro
                | Paralelo (Circuito a) (Circuito a) -- lado a lado
  deriving (Show, Eq)

data Parte = Primera | Segunda
  deriving (Show, Eq)

type Camino = [Parte]

-- función ya dada: las etiquetas de todas las lámparas, de la primera parte a la segunda
lamparas :: Circuito a -> [a]
lamparas (Lampara x)      = [x]
lamparas Corte            = []
lamparas (Serie c1 c2)    = lamparas c1 ++ lamparas c2
lamparas (Paralelo c1 c2) = lamparas c1 ++ lamparas c2

-- circuitos armados en clase
velador :: Circuito String
velador = Serie (Lampara "amarilla") (Paralelo (Lampara "roja") Corte)

guirnalda :: Circuito String
guirnalda = Paralelo (Serie (Lampara "verde") Corte) (Serie (Lampara "azul") (Lampara "blanca"))

tablero :: Circuito Int
tablero = Serie (Paralelo (Lampara 1) (Lampara 2)) (Serie (Lampara 3) (Paralelo Corte (Lampara 4)))
```

En la `guirnalda`, la lámpara verde está en serie con un corte y nunca se prende, pero la otra rama conduce: la guirnalda conduce y prende la azul y la blanca.

## Ejercicio 1 - Recursión explícita

Definir por recursión explícita las siguientes funciones.

**a)** `conduce`, que indica si el circuito conduce.
- `conduce velador = True`
- `conduce guirnalda = True`
- `conduce (Serie (Lampara "x") Corte) = False`
- `conduce (Paralelo Corte Corte) = False`

```haskell
conduce :: Circuito a -> Bool
conduce = undefined
```

**b)** `seEncienden`, que describe las etiquetas de las lámparas que se prenden al conectar el circuito a la pila, de la primera parte a la segunda.
- `seEncienden velador = ["amarilla","roja"]`
- `seEncienden guirnalda = ["azul","blanca"]`
- `seEncienden tablero = [1,2,3,4]`
- `seEncienden (Serie (Lampara "x") Corte) = []`

```haskell
seEncienden :: Circuito a -> [a]
seEncienden = undefined
```

**c)** `quemar`, que dada una etiqueta describe el circuito en el que se quemaron todas las lámparas con esa etiqueta.
- `quemar "roja" velador = Serie (Lampara "amarilla") (Paralelo Corte Corte)`
- `conduce (quemar "roja" velador) = False`
- `seEncienden (quemar 4 tablero) = []`
- `seEncienden (quemar "azul" guirnalda) = []`

```haskell
quemar :: Eq a => a -> Circuito a -> Circuito a
quemar = undefined
```

**d)** `simplificar`, que describe el circuito sin piezas inútiles, como pide el profesor de Tecnología para la entrega. Una serie con un corte en alguna de sus partes se reemplaza por un corte: sus lámparas nunca se iban a prender. Un paralelo con una rama que es un corte se reemplaza por la otra rama. En el resultado no puede quedar ninguna serie ni ningún paralelo que tenga un corte como parte.
- `simplificar velador = Serie (Lampara "amarilla") (Lampara "roja")`
- `simplificar guirnalda = Serie (Lampara "azul") (Lampara "blanca")`
- `simplificar (quemar 4 tablero) = Corte`
- `simplificar (Serie (Paralelo Corte Corte) (Lampara "x")) = Corte`
- `simplificar tablero = Serie (Paralelo (Lampara 1) (Lampara 2)) (Serie (Lampara 3) (Lampara 4))`

```haskell
simplificar :: Circuito a -> Circuito a
simplificar = undefined
```

**e)** `caminoA`, que dada una etiqueta describe el camino hasta la primera lámpara con esa etiqueta, buscando antes en la primera parte que en la segunda, o `Nothing` si no hay ninguna.
- `caminoA "roja" velador = Just [Segunda,Primera]`
- `caminoA 4 tablero = Just [Segunda,Segunda,Segunda]`
- `caminoA "verde" guirnalda = Just [Primera,Primera]`
- `caminoA "verde" (simplificar guirnalda) = Nothing`
- `caminoA "lila" velador = Nothing`

```haskell
caminoA :: Eq a => a -> Circuito a -> Maybe Camino
caminoA = undefined
```

## Ejercicio 2 - Demostración

Demostrar la siguiente propiedad.

```
¿ conduce . simplificar = conduce ?
```

## Ejercicio 3 - Esquemas

Dar los tipos y escribir los esquemas de recursión estructural y primitiva para `Circuito`.

```haskell
foldCircuito = undefined
```

```haskell
recCircuito = undefined
```

## Ejercicio 4 - Reescritura

Escribir versiones de todas las funciones del Ejercicio 1 utilizando esquemas, sin usar recursión explícita en ninguna función diferente de los esquemas.

```haskell
conduce' :: Circuito a -> Bool
conduce' = undefined

seEncienden' :: Circuito a -> [a]
seEncienden' = undefined

quemar' :: Eq a => a -> Circuito a -> Circuito a
quemar' = undefined

simplificar' :: Circuito a -> Circuito a
simplificar' = undefined

caminoA' :: Eq a => a -> Circuito a -> Maybe Camino
caminoA' = undefined
```

## Ejercicio 5 - Listas

Definir las siguientes funciones **sin recursión explícita**. Se pueden usar las siguientes funciones:

```haskell
-- filter :: (a -> Bool) -> [a] -> [a]
-- elem   :: Eq a => a -> [a] -> Bool
-- not    :: Bool -> Bool
```

**a)** `imprescindibles`, que describe las etiquetas de las lámparas que, si se queman, hacen que un circuito que conducía deje de conducir, en el orden de `lamparas`. Si el circuito no conduce, no hay ninguna.
- `imprescindibles velador = ["amarilla","roja"]`
- `imprescindibles guirnalda = ["azul","blanca"]`
- `imprescindibles tablero = [3,4]`
- `imprescindibles (quemar 3 tablero) = []`

```haskell
imprescindibles :: Eq a => Circuito a -> [a]
imprescindibles = undefined
```

**b)** `planilla`, que describe, para cada lámpara en el orden de `lamparas`, su etiqueta y si se prende, para que el docente la complete.
- `planilla guirnalda = [("verde",False),("azul",True),("blanca",True)]`
- `planilla (quemar 1 tablero) = [(2,True),(3,True),(4,True)]`

```haskell
planilla :: Eq a => Circuito a -> [(a, Bool)]
planilla = undefined
```

## Pruebas

```haskell
main :: IO ()
main = do
  print (map conduce [velador, guirnalda])                       -- [True,True]
  print (conduce (Serie (Lampara "x") Corte))                    -- False
  print (conduce (Paralelo Corte (Corte :: Circuito Int)))       -- False
  print (seEncienden velador)                                    -- ["amarilla","roja"]
  print (seEncienden guirnalda)                                  -- ["azul","blanca"]
  print (seEncienden tablero)                                    -- [1,2,3,4]
  print (seEncienden (Serie (Lampara "x") Corte))                -- []
  print (quemar "roja" velador)                                  -- Serie (Lampara "amarilla") (Paralelo Corte Corte)
  print (conduce (quemar "roja" velador))                        -- False
  print (seEncienden (quemar 4 tablero))                         -- []
  print (seEncienden (quemar "azul" guirnalda))                  -- []
  print (simplificar velador)                                    -- Serie (Lampara "amarilla") (Lampara "roja")
  print (simplificar guirnalda)                                  -- Serie (Lampara "azul") (Lampara "blanca")
  print (simplificar (quemar 4 tablero))                         -- Corte
  print (simplificar (Serie (Paralelo Corte Corte) (Lampara "x")))   -- Corte
  print (simplificar tablero)
    -- Serie (Paralelo (Lampara 1) (Lampara 2)) (Serie (Lampara 3) (Lampara 4))
  print (caminoA "roja" velador)                                 -- Just [Segunda,Primera]
  print (caminoA 4 tablero)                                      -- Just [Segunda,Segunda,Segunda]
  print (caminoA "verde" guirnalda)                              -- Just [Primera,Primera]
  print (caminoA "verde" (simplificar guirnalda))                -- Nothing
  print (caminoA "lila" velador)                                 -- Nothing
  print (imprescindibles velador)                                -- ["amarilla","roja"]
  print (imprescindibles guirnalda)                              -- ["azul","blanca"]
  print (imprescindibles tablero)                                -- [3,4]
  print (imprescindibles (quemar 3 tablero))                     -- []
  print (planilla guirnalda)                                     -- [("verde",False),("azul",True),("blanca",True)]
  print (planilla (quemar 1 tablero))                            -- [(2,True),(3,True),(4,True)]
  -- reescrituras = definiciones explícitas
  let cs = [velador, guirnalda, quemar "roja" velador, quemar "azul" guirnalda,
            Serie (Paralelo Corte Corte) (Lampara "x"), Paralelo (Serie Corte Corte) (Lampara "q")]
      ts = [tablero, quemar 4 tablero, quemar 1 (quemar 2 tablero)]
  print (and [ conduce' c == conduce c && seEncienden' c == seEncienden c
               && quemar' "roja" c == quemar "roja" c && simplificar' c == simplificar c
               && caminoA' "blanca" c == caminoA "blanca" c | c <- cs ]
         && and [ seEncienden' t == seEncienden t && simplificar' t == simplificar t
                  && caminoA' 4 t == caminoA 4 t | t <- ts ])   -- True
  -- propiedad del Ejercicio 2 sobre ejemplos
  print (and [ conduce (simplificar c) == conduce c | c <- cs ]
         && and [ conduce (simplificar t) == conduce t | t <- ts ])   -- True
```
