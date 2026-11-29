# Programación Funcional - Parcial de práctica - La Fiesta de Mica

Libro abierto. Se pueden usar funciones y propiedades vistas en clase citando su origen (`map`, `(++)`, `length`, `fmap`, etc.); lo demás se define o se demuestra.

## Base para copiar

Buenas, soy **DJ Toti**. El sábado pasamos música en los 15 de Mica y la familia me pidió la grilla por escrito, porque "la otra vez el DJ hizo lo que quiso". Acá va, en el tipo `Fiesta`.

Una parte de la fiesta puede ser un **tema**, con su título, su género y lo que dura en minutos. Puede ser un **brindis**: unos minutos sin música mientras el tío Rubén dice unas palabras, que nunca son pocas. Puede ser una **tanda**, en la que suena una parte y, cuando termina, la otra. Y está el famoso **bis**: cada bis trae anotado un pedido de la pista sobre **los géneros de esa parte, tal como figuran en la grilla** (los da la función `generos`, ya hecha). Si los géneros cumplen el pedido, la gente pide otra y la parte suena **dos veces seguidas**. Si no, suena una vez. En la grilla escrita un bis no repite nada: la repetición pasa recién en la pista.

```haskell
import Data.List (sortBy, groupBy)

type Titulo  = String
type Genero  = String
type Minutos = Int

data Fiesta = Tema Titulo Genero Minutos     -- suena un tema
            | Brindis Minutos                -- minutos sin música
            | Bis ([Genero] -> Bool) Fiesta  -- si los géneros de la parte cumplen el pedido, suena dos veces seguidas
            | Tanda Fiesta Fiesta            -- una parte y, cuando termina, la otra

instance Show Fiesta where
  showsPrec d p = showParen (d > 10) (showString (texto p))
    where texto (Tema t g m)  = "Tema " ++ show t ++ " " ++ show g ++ " " ++ show m
          texto (Brindis m)   = "Brindis " ++ show m
          texto (Bis _ q)     = "Bis <fun> " ++ showsPrec 11 q ""
          texto (Tanda q1 q2) = "Tanda " ++ showsPrec 11 q1 "" ++ " " ++ showsPrec 11 q2 ""

-- función ya dada: los géneros tal como figuran en la grilla
generos :: Fiesta -> [Genero]
generos (Tema _ g _)  = [g]                         -- generos.1
generos (Brindis _)   = []                          -- generos.2
generos (Bis _ p)     = generos p                   -- generos.3
generos (Tanda p1 p2) = generos p1 ++ generos p2    -- generos.4

-- la grilla del sábado
entrada :: Fiesta
entrada = Tanda (Tema "Vals" "clasica" 4) (Brindis 3)

previa :: Fiesta
previa = Bis (elem "cumbia") (Tanda (Tema "Cumbia del Sol" "cumbia" 3) (Tema "Tusa" "reggaeton" 4))

fiesta :: Fiesta
fiesta = Tanda entrada
               (Tanda previa
                      (Bis (all (== "rock")) (Tanda (Tema "Muchacha" "rock" 5) (Tema "Tusa" "reggaeton" 4))))

-- el pedido de Mica: su canción siempre va dos veces,
-- y si la parte es de un solo género, la piden de nuevo
laDeMica :: Fiesta
laDeMica = Bis (\gs -> length gs == 1) (Bis (const True) (Tema "La de Mica" "pop" 2))
```

`generos fiesta` es `["clasica","cumbia","reggaeton","rock","reggaeton"]`. En la `previa` hay cumbia, así que esa tanda suena dos veces. El último bis pide "todo rock" y hay un reggaetón: suena una vez.

## Ejercicio 1 - Recursión explícita

Definir por recursión explícita las siguientes funciones.

**a)** `duracion`, que describe cuántos minutos dura una parte de la fiesta, contando lo que se repite.
- `duracion entrada = 7`
- `duracion previa = 14`
- `duracion fiesta = 30`
- `duracion laDeMica = 8`

```haskell
duracion :: Fiesta -> Minutos
duracion = undefined
```

**b)** `temasQueSuenan`, que describe los títulos de los temas en el orden en que suenan, con repeticiones.
- `temasQueSuenan entrada = ["Vals"]`
- `temasQueSuenan previa = ["Cumbia del Sol","Tusa","Cumbia del Sol","Tusa"]`
- `temasQueSuenan fiesta = ["Vals","Cumbia del Sol","Tusa","Cumbia del Sol","Tusa","Muchacha","Tusa"]`
- `temasQueSuenan laDeMica = ["La de Mica","La de Mica","La de Mica","La de Mica"]`
- `temasQueSuenan (Brindis 5) = []`

```haskell
temasQueSuenan :: Fiesta -> [Titulo]
temasQueSuenan = undefined
```

**c)** `remixar`, que dada una función sobre títulos describe la parte en la que se le aplicó esa función a cada título. Para el after, todo va en versión remix. Lo demás no cambia.
- `remixar ("RMX " ++) previa` muestra `Bis <fun> (Tanda (Tema "RMX Cumbia del Sol" "cumbia" 3) (Tema "RMX Tusa" "reggaeton" 4))`
- `temasQueSuenan (remixar ("RMX " ++) entrada) = ["RMX Vals"]`
- `duracion (remixar reverse fiesta) = 30`

```haskell
remixar :: (Titulo -> Titulo) -> Fiesta -> Fiesta
remixar = undefined
```

**d)** `primerTemaDe`, que dado un género describe el título del primer tema de ese género que suena, o `Nothing` si no suena ninguno.
- `primerTemaDe "reggaeton" fiesta = Just "Tusa"`
- `primerTemaDe "rock" fiesta = Just "Muchacha"`
- `primerTemaDe "jazz" fiesta = Nothing`
- `primerTemaDe "pop" laDeMica = Just "La de Mica"`
- `primerTemaDe "rock" (Tanda (Tema "Muchacha" "rock" 5) (Tema "De musica ligera" "rock" 6)) = Just "Muchacha"`

```haskell
primerTemaDe :: Genero -> Fiesta -> Maybe Titulo
primerTemaDe = undefined
```

**e)** `grabar`, que describe la parte tal como quedó en el video de la fiesta: sin ningún bis. Lo que se repitió aparece como una tanda de la parte grabada consigo misma, y lo que no se repitió aparece una sola vez.
- `grabar previa` muestra `Tanda (Tanda (Tema "Cumbia del Sol" "cumbia" 3) (Tema "Tusa" "reggaeton" 4)) (Tanda (Tema "Cumbia del Sol" "cumbia" 3) (Tema "Tusa" "reggaeton" 4))`
- `grabar laDeMica` muestra `Tanda (Tanda (Tema "La de Mica" "pop" 2) (Tema "La de Mica" "pop" 2)) (Tanda (Tema "La de Mica" "pop" 2) (Tema "La de Mica" "pop" 2))`
- `duracion (grabar fiesta) = 30`
- `temasQueSuenan (grabar fiesta) = temasQueSuenan fiesta`

```haskell
grabar :: Fiesta -> Fiesta
grabar = undefined
```

## Ejercicio 2 - Demostración

Demostrar la siguiente propiedad. Se puede usar sin demostrar el lema dado.

```
¿ para todo f. temasQueSuenan . remixar f = map f . temasQueSuenan ?

MAP-APP) para todo f. para todo xs. para todo ys. map f (xs ++ ys) = map f xs ++ map f ys
```

## Ejercicio 3 - Esquemas

Dar los tipos y escribir los esquemas de recursión estructural y primitiva para `Fiesta`.

```haskell
foldFiesta = undefined
```

```haskell
recFiesta = undefined
```

## Ejercicio 4 - Reescritura

Escribir versiones de todas las funciones del Ejercicio 1 utilizando esquemas, sin usar recursión explícita en ninguna función diferente de los esquemas.

```haskell
duracion' :: Fiesta -> Minutos
duracion' = undefined

temasQueSuenan' :: Fiesta -> [Titulo]
temasQueSuenan' = undefined

remixar' :: (Titulo -> Titulo) -> Fiesta -> Fiesta
remixar' = undefined

primerTemaDe' :: Genero -> Fiesta -> Maybe Titulo
primerTemaDe' = undefined

grabar' :: Fiesta -> Fiesta
grabar' = undefined
```

## Ejercicio 5 - Listas

Definir las siguientes funciones **sin recursión explícita**. Se pueden usar las siguientes funciones:

```haskell
-- compare :: Ord a => a -> a -> Ordering
-- sortBy  :: (a -> a -> Ordering) -> [a] -> [a]     -- Data.List
-- groupBy :: (a -> a -> Bool) -> [a] -> [[a]]       -- Data.List
```

**a)** `vecesQueSuena`, que describe cuántas veces suena cada tema, sin títulos repetidos. Va de la más repetida a la menos repetida; a igual cantidad, por orden alfabético del título.
- `vecesQueSuena fiesta = [("Tusa",3),("Cumbia del Sol",2),("Muchacha",1),("Vals",1)]`
- `vecesQueSuena laDeMica = [("La de Mica",4)]`
- `vecesQueSuena (Brindis 5) = []`

```haskell
vecesQueSuena :: Fiesta -> [(Titulo, Int)]
vecesQueSuena = undefined
```

**b)** `temaDeLaNoche`, que describe el tema que más veces sonó (a igual cantidad, el primero en orden alfabético), o `Nothing` si no sonó ningún tema.
- `temaDeLaNoche fiesta = Just "Tusa"`
- `temaDeLaNoche entrada = Just "Vals"`
- `temaDeLaNoche (Brindis 5) = Nothing`

```haskell
temaDeLaNoche :: Fiesta -> Maybe Titulo
temaDeLaNoche = undefined
```

## Pruebas

```haskell
main :: IO ()
main = do
  print (map duracion [entrada, previa, fiesta, laDeMica])      -- [7,14,30,8]
  print (temasQueSuenan entrada)                                -- ["Vals"]
  print (temasQueSuenan previa)                                 -- ["Cumbia del Sol","Tusa","Cumbia del Sol","Tusa"]
  print (temasQueSuenan fiesta)
    -- ["Vals","Cumbia del Sol","Tusa","Cumbia del Sol","Tusa","Muchacha","Tusa"]
  print (temasQueSuenan laDeMica)                               -- ["La de Mica","La de Mica","La de Mica","La de Mica"]
  print (temasQueSuenan (Brindis 5))                            -- []
  print (remixar ("RMX " ++) previa)
    -- Bis <fun> (Tanda (Tema "RMX Cumbia del Sol" "cumbia" 3) (Tema "RMX Tusa" "reggaeton" 4))
  print (temasQueSuenan (remixar ("RMX " ++) entrada))          -- ["RMX Vals"]
  print (duracion (remixar reverse fiesta))                     -- 30
  print (map (\g -> primerTemaDe g fiesta) ["reggaeton", "rock", "jazz"])
    -- [Just "Tusa",Just "Muchacha",Nothing]
  print (primerTemaDe "pop" laDeMica)                           -- Just "La de Mica"
  print (primerTemaDe "rock" (Tanda (Tema "Muchacha" "rock" 5) (Tema "De musica ligera" "rock" 6)))   -- Just "Muchacha"
  print (grabar previa)
    -- Tanda (Tanda (Tema "Cumbia del Sol" "cumbia" 3) (Tema "Tusa" "reggaeton" 4)) (Tanda (Tema "Cumbia del Sol" "cumbia" 3) (Tema "Tusa" "reggaeton" 4))
  print (grabar laDeMica)
    -- Tanda (Tanda (Tema "La de Mica" "pop" 2) (Tema "La de Mica" "pop" 2)) (Tanda (Tema "La de Mica" "pop" 2) (Tema "La de Mica" "pop" 2))
  print (duracion (grabar fiesta))                              -- 30
  print (temasQueSuenan (grabar fiesta) == temasQueSuenan fiesta)   -- True
  print (vecesQueSuena fiesta)                                  -- [("Tusa",3),("Cumbia del Sol",2),("Muchacha",1),("Vals",1)]
  print (vecesQueSuena laDeMica)                                -- [("La de Mica",4)]
  print (vecesQueSuena (Brindis 5))                             -- []
  print (map temaDeLaNoche [fiesta, entrada, Brindis 5])        -- [Just "Tusa",Just "Vals",Nothing]
  -- reescrituras = definiciones explícitas
  let ps = [entrada, previa, fiesta, laDeMica, Brindis 5, grabar fiesta, Bis (const False) fiesta]
  print (and [ duracion' p == duracion p
               && temasQueSuenan' p == temasQueSuenan p
               && show (remixar' ("x" ++) p) == show (remixar ("x" ++) p)
               && show (grabar' p) == show (grabar p)
             | p <- ps ])                                       -- True
  print (and [ primerTemaDe' g p == primerTemaDe g p
             | p <- ps, g <- ["clasica", "cumbia", "reggaeton", "rock", "pop", "jazz"] ])   -- True
  -- propiedad del Ejercicio 2 sobre ejemplos
  print (and [ temasQueSuenan (remixar f p) == map f (temasQueSuenan p)
             | p <- ps, f <- [("RMX " ++), reverse] ])          -- True
```
