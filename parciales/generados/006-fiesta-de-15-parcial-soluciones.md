# SOLUCIONES - La Fiesta de Mica (parcial, 5 ejercicios)

> Spoiler completo. Intentá primero `006-fiesta-de-15-parcial.md`. Es una solución posible: si tu ej. 1 es distinto, tu demo también.

&nbsp;

&nbsp;

&nbsp;

## Ejercicio 1

```haskell
duracion :: Fiesta -> Minutos
duracion (Tema _ _ m)  = m
duracion (Brindis m)   = m
duracion (Bis q p)     = if q (generos p) then 2 * duracion p else duracion p
duracion (Tanda p1 p2) = duracion p1 + duracion p2

temasQueSuenan :: Fiesta -> [Titulo]
temasQueSuenan (Tema t _ _)  = [t]                                             -- temasQueSuenan.1
temasQueSuenan (Brindis _)   = []                                              -- temasQueSuenan.2
temasQueSuenan (Bis q p)     = if q (generos p)
                                 then temasQueSuenan p ++ temasQueSuenan p
                                 else temasQueSuenan p                         -- temasQueSuenan.3
temasQueSuenan (Tanda p1 p2) = temasQueSuenan p1 ++ temasQueSuenan p2          -- temasQueSuenan.4

remixar :: (Titulo -> Titulo) -> Fiesta -> Fiesta
remixar f (Tema t g m)  = Tema (f t) g m                                       -- remixar.1
remixar f (Brindis m)   = Brindis m                                            -- remixar.2
remixar f (Bis q p)     = Bis q (remixar f p)                                  -- remixar.3
remixar f (Tanda p1 p2) = Tanda (remixar f p1) (remixar f p2)                  -- remixar.4

primerTemaDe :: Genero -> Fiesta -> Maybe Titulo
primerTemaDe x (Tema t g _)  = if x == g then Just t else Nothing
primerTemaDe x (Brindis _)   = Nothing
primerTemaDe x (Bis _ p)     = primerTemaDe x p
primerTemaDe x (Tanda p1 p2) = siNoEsta (primerTemaDe x p1) (primerTemaDe x p2)

siNoEsta :: Maybe a -> Maybe a -> Maybe a
siNoEsta Nothing my = my
siNoEsta mx      _  = mx

grabar :: Fiesta -> Fiesta
grabar (Tema t g m)  = Tema t g m
grabar (Brindis m)   = Brindis m
grabar (Bis q p)     = if q (generos p) then Tanda (grabar p) (grabar p) else grabar p
grabar (Tanda p1 p2) = Tanda (grabar p1) (grabar p2)
```

Trampas:
- **`grabar`, caso `Bis`:** la condición va sobre `generos p`, la parte **original**. Con `generos (grabar p)`, `laDeMica` sale dos veces en vez de cuatro: grabar el bis de adentro duplica `"pop"`, y el pedido "un solo género" deja de cumplirse.
- **`primerTemaDe`, caso `Bis`:** la parte suena al menos una vez, se cumpla el pedido o no. Devolver `Nothing` cuando el pedido no se cumple falla en `primerTemaDe "rock" fiesta` (da `Nothing` en vez de `Just "Muchacha"`).
- **`primerTemaDe`, caso `Tanda`:** manda la primera parte. Con `siNoEsta` al revés, el ejemplo de los dos temas de rock da `Just "De musica ligera"`.

## Ejercicio 2

Ecuaciones de `map` usadas: `map f [] = []` (map.1), `map f (x:xs) = f x : map f xs` (map.2).

```
PROP: ¿ para todo f. temasQueSuenan . remixar f = map f . temasQueSuenan ?
DEM:
Por principio de extensionalidad, es equivalente decir
    ¿ para todo f. para todo p. (temasQueSuenan . remixar f) p = (map f . temasQueSuenan) p ?
Por def. de (.), en ambos lados, es equivalente decir
    ¿ para todo f. para todo p. temasQueSuenan (remixar f p) = map f (temasQueSuenan p) ?
Sea f :: Titulo -> Titulo, p :: Fiesta.
Por principio de inducción estructural, sobre la estructura de p.

casoBase1) p = Tema t g m
  TI) ¿ temasQueSuenan (remixar f (Tema t g m)) = map f (temasQueSuenan (Tema t g m)) ?

casoBase2) p = Brindis m
  TI) ¿ temasQueSuenan (remixar f (Brindis m)) = map f (temasQueSuenan (Brindis m)) ?

casoInductivo1) p = Bis q p1
  HI) ¡ temasQueSuenan (remixar f p1) = map f (temasQueSuenan p1) !
  TI) ¿ temasQueSuenan (remixar f (Bis q p1)) = map f (temasQueSuenan (Bis q p1)) ?

casoInductivo2) p = Tanda p1 p2
  HI1) ¡ temasQueSuenan (remixar f p1) = map f (temasQueSuenan p1) !
  HI2) ¡ temasQueSuenan (remixar f p2) = map f (temasQueSuenan p2) !
  TI)  ¿ temasQueSuenan (remixar f (Tanda p1 p2)) = map f (temasQueSuenan (Tanda p1 p2)) ?

DEMO:

casoBase1)
LI)  temasQueSuenan (remixar f (Tema t g m))
=                                                   (remixar.1)
     temasQueSuenan (Tema (f t) g m)
=                                                   (temasQueSuenan.1)
     [f t]
LD)  map f (temasQueSuenan (Tema t g m))
=                                                   (temasQueSuenan.1)
     map f [t]
=                                                   (map.2)
     f t : map f []
=                                                   (map.1)
     f t : []
Es [f t].
VALE ESTE CASO

casoBase2)
LI)  temasQueSuenan (remixar f (Brindis m))
=                                                   (remixar.2)
     temasQueSuenan (Brindis m)
=                                                   (temasQueSuenan.2)
     []
LD)  map f (temasQueSuenan (Brindis m))
=                                                   (temasQueSuenan.2)
     map f []
=                                                   (map.1)
     []
VALE ESTE CASO

casoInductivo1)
LI)  temasQueSuenan (remixar f (Bis q p1))
=                                                   (remixar.3)
     temasQueSuenan (Bis q (remixar f p1))
=                                                   (temasQueSuenan.3)
     if q (generos (remixar f p1))
       then temasQueSuenan (remixar f p1) ++ temasQueSuenan (remixar f p1)
       else temasQueSuenan (remixar f p1)
=                                                   (LEMA-GEN)
     if q (generos p1)
       then temasQueSuenan (remixar f p1) ++ temasQueSuenan (remixar f p1)
       else temasQueSuenan (remixar f p1)
=                                                   (HI, en las tres apariciones)
     if q (generos p1)
       then map f (temasQueSuenan p1) ++ map f (temasQueSuenan p1)
       else map f (temasQueSuenan p1)

LD)  map f (temasQueSuenan (Bis q p1))
=                                                   (temasQueSuenan.3)
     map f (if q (generos p1)
              then temasQueSuenan p1 ++ temasQueSuenan p1
              else temasQueSuenan p1)
=                                                   (LEMA-MAP-IF)
     if q (generos p1)
       then map f (temasQueSuenan p1 ++ temasQueSuenan p1)
       else map f (temasQueSuenan p1)
=                                                   (MAP-APP)
     if q (generos p1)
       then map f (temasQueSuenan p1) ++ map f (temasQueSuenan p1)
       else map f (temasQueSuenan p1)
VALE ESTE CASO

casoInductivo2)
LI)  temasQueSuenan (remixar f (Tanda p1 p2))
=                                                   (remixar.4)
     temasQueSuenan (Tanda (remixar f p1) (remixar f p2))
=                                                   (temasQueSuenan.4)
     temasQueSuenan (remixar f p1) ++ temasQueSuenan (remixar f p2)
=                                                   (HI1)
     map f (temasQueSuenan p1) ++ temasQueSuenan (remixar f p2)
=                                                   (HI2)
     map f (temasQueSuenan p1) ++ map f (temasQueSuenan p2)
LD)  map f (temasQueSuenan (Tanda p1 p2))
=                                                   (temasQueSuenan.4)
     map f (temasQueSuenan p1 ++ temasQueSuenan p2)
=                                                   (MAP-APP)
     map f (temasQueSuenan p1) ++ map f (temasQueSuenan p2)
VALE ESTE CASO

La propiedad vale.
```

### Lemas

```
LEMA-GEN) ¿ para todo f. para todo p. generos (remixar f p) = generos p ?
DEM:
Sea f :: Titulo -> Titulo, p :: Fiesta.
Por principio de inducción estructural, sobre la estructura de p.

casoBase1) p = Tema t g m
  TI) ¿ generos (remixar f (Tema t g m)) = generos (Tema t g m) ?
casoBase2) p = Brindis m
  TI) ¿ generos (remixar f (Brindis m)) = generos (Brindis m) ?
casoInductivo1) p = Bis q p1
  HI) ¡ generos (remixar f p1) = generos p1 !
  TI) ¿ generos (remixar f (Bis q p1)) = generos (Bis q p1) ?
casoInductivo2) p = Tanda p1 p2
  HI1) ¡ generos (remixar f p1) = generos p1 !
  HI2) ¡ generos (remixar f p2) = generos p2 !
  TI)  ¿ generos (remixar f (Tanda p1 p2)) = generos (Tanda p1 p2) ?

DEMO:
casoBase1)
LI)  generos (remixar f (Tema t g m))
=                                                   (remixar.1)
     generos (Tema (f t) g m)
=                                                   (generos.1)
     [g]
LD)  generos (Tema t g m)
=                                                   (generos.1)
     [g]
VALE ESTE CASO

casoBase2)
LI)  generos (remixar f (Brindis m))
=                                                   (remixar.2)
     generos (Brindis m)
Llegué al LD.
VALE ESTE CASO

casoInductivo1)
LI)  generos (remixar f (Bis q p1))
=                                                   (remixar.3)
     generos (Bis q (remixar f p1))
=                                                   (generos.3)
     generos (remixar f p1)
=                                                   (HI)
     generos p1
LD)  generos (Bis q p1)
=                                                   (generos.3)
     generos p1
VALE ESTE CASO

casoInductivo2)
LI)  generos (remixar f (Tanda p1 p2))
=                                                   (remixar.4)
     generos (Tanda (remixar f p1) (remixar f p2))
=                                                   (generos.4)
     generos (remixar f p1) ++ generos (remixar f p2)
=                                                   (HI1)
     generos p1 ++ generos (remixar f p2)
=                                                   (HI2)
     generos p1 ++ generos p2
LD)  generos (Tanda p1 p2)
=                                                   (generos.4)
     generos p1 ++ generos p2
VALE ESTE CASO

El lema vale.
```

```
LEMA-MAP-IF) ¿ para todo f. para todo c. para todo xs. para todo ys.
               map f (if c then xs else ys) = if c then map f xs else map f ys ?
DEM:
Sea f :: Titulo -> Titulo, c :: Bool, xs :: [Titulo], ys :: [Titulo].
Por casos sobre c (exhaustivos y disjuntos):
  C1) c = True    C2) c = False    C3) c = ⊥ (por ejemplo, un pedido que no termina)

C1)
LI)  map f (if True then xs else ys)
=                                                   (def. if, rama then)
     map f xs
LD)  if True then map f xs else map f ys
=                                                   (def. if, rama then)
     map f xs
VALE ESTE CASO

C2) igual, con la rama else: los dos lados dan map f ys.
VALE ESTE CASO

C3)
LI)  map f (if ⊥ then xs else ys)
=                                                   (if es estricto en la condición)
     map f ⊥
=                                                   (map f es estricta: hace pattern matching sobre la lista)
     ⊥
LD)  if ⊥ then map f xs else map f ys
=                                                   (if es estricto en la condición)
     ⊥
VALE ESTE CASO

El lema vale.
```

Sin el caso C3, o sin decir que `map f` es estricta, el profe marca lo mismo que en Recetas ("te falta que (*n) es estricta").

## Ejercicio 3

```haskell
foldFiesta :: (Titulo -> Genero -> Minutos -> b) -> (Minutos -> b) -> (([Genero] -> Bool) -> b -> b)
           -> (b -> b -> b) -> Fiesta -> b
foldFiesta t b s n (Tema x g m)  = t x g m
foldFiesta t b s n (Brindis m)   = b m
foldFiesta t b s n (Bis q p)     = s q (foldFiesta t b s n p)
foldFiesta t b s n (Tanda p1 p2) = n (foldFiesta t b s n p1) (foldFiesta t b s n p2)

recFiesta :: (Titulo -> Genero -> Minutos -> b) -> (Minutos -> b)
          -> (([Genero] -> Bool) -> Fiesta -> b -> b)
          -> (Fiesta -> b -> Fiesta -> b -> b) -> Fiesta -> b
recFiesta t b s n (Tema x g m)  = t x g m
recFiesta t b s n (Brindis m)   = b m
recFiesta t b s n (Bis q p)     = s q p (recFiesta t b s n p)
recFiesta t b s n (Tanda p1 p2) = n p1 (recFiesta t b s n p1) p2 (recFiesta t b s n p2)
```

## Ejercicio 4

```haskell
duracion' :: Fiesta -> Minutos
duracion' = recFiesta (\_ _ m -> m) id
                      (\q p h -> if q (generos p) then 2 * h else h)
                      (\_ h1 _ h2 -> h1 + h2)

temasQueSuenan' :: Fiesta -> [Titulo]
temasQueSuenan' = recFiesta (\t _ _ -> [t]) (const [])
                            (\q p h -> if q (generos p) then h ++ h else h)
                            (\_ h1 _ h2 -> h1 ++ h2)

remixar' :: (Titulo -> Titulo) -> Fiesta -> Fiesta
remixar' f = foldFiesta (\t g m -> Tema (f t) g m) Brindis Bis Tanda

primerTemaDe' :: Genero -> Fiesta -> Maybe Titulo
primerTemaDe' x = foldFiesta (\t g _ -> if x == g then Just t else Nothing)
                             (const Nothing)
                             (\_ h -> h)
                             siNoEsta

grabar' :: Fiesta -> Fiesta
grabar' = recFiesta Tema Brindis
                    (\q p h -> if q (generos p) then Tanda h h else h)
                    (\_ h1 _ h2 -> Tanda h1 h2)
```

- **`rec` en `duracion'`, `temasQueSuenan'` y `grabar'`:** el `Bis` necesita `generos p` de la parte original, que el resultado recursivo no trae.
- **`fold` en `remixar'` y `primerTemaDe'`:** alcanza. Con `rec` cabe "¿Por qué no foldFiesta?".

## Ejercicio 5

```haskell
vecesQueSuena :: Fiesta -> [(Titulo, Int)]
vecesQueSuena = sortBy masVecesPrimero
              . map contar
              . groupBy (\x y -> x == y)
              . sortBy compare
              . temasQueSuenan
  where contar ts = (head ts, length ts)      -- groupBy no da grupos vacíos
        masVecesPrimero (t1, n1) (t2, n2) = if n1 == n2 then compare t1 t2 else compare n2 n1

temaDeLaNoche :: Fiesta -> Maybe Titulo
temaDeLaNoche p = case vecesQueSuena p of
                    []         -> Nothing
                    ((t,_):_) -> Just t
```

- `groupBy` junta solo elementos **consecutivos**: hay que ordenar por título antes de agrupar.
- El comparador de `sortBy` devuelve `Ordering`. Con `Bool` cabe "No tipa".
- `compare n2 n1`, con los argumentos dados vuelta, ordena de mayor a menor.

## Qué mira la corrección

| Inciso | Error típico | Marca probable | Letra probable |
|---|---|---|---|
| 1a, 1b | en `Bis`, mirar `duracion` o `temasQueSuenan` en vez de `generos p` | da mal | R a R- |
| 1d | en `Bis`, devolver `Nothing` si el pedido no se cumple, o `siNoEsta` al revés en `Tanda` | da mal / "Al revés" | R- |
| 1e | la condición sobre `generos (grabar p)` | "El análisis debe ser sobre el original" | R- a R-- (Recetas, 1e) |
| 2 · lema | falta `LEMA-GEN` (el importante) o solo el del `if` | "Falta lema" | — |
| 2 · CI | `LEMA-MAP-IF` sin decir que `map f` es estricta | "map f estricta" | B- a R+ |
| 4 | `fold` en `grabar'` pasando `generos` del resultado | "No tipa" o da mal | R-- |
| 5a | comparador con `Bool`, o agrupar sin ordenar antes | "No tipa" / da mal | R- |

Letras según `profe-calificador-pf/calibracion.md`.

Columnas de la grilla (las mismas 20 de Recetas):

```
1: a b c d e  ║  2: PL CB CI LE  ║  3: ET ED PT PD  ║  4: a b c d e  ║  5: a b
```

## Nota final

- **Nivel:** `parcial`, 5 ejercicios, como Recetas.
- **Forma:** dos casos base (tema y brindis), un unario con predicado y un binario en serie. Sin constructor de relleno.
- **Tono:** el DJ escribiendo para la familia.
- **Mecánica de cada parcial real:**
  - de Recetas: el predicado sobre una observación dada y la trampa de original contra procesado;
  - de Spaceship: el lema de conmutación con `map`.
  - Lo nuevo: el efecto del predicado es **repetir**, no elegir.
- **Verificado con `runghc`:**
  - todos los ejemplos;
  - las reescrituras contra las explícitas, en 7 fiestas;
  - la propiedad y `LEMA-GEN` con dos funciones de remix;
  - que `generos (grabar previa)` difiere de `generos previa`, que es lo que hace caer la trampa;
  - las dos trampas de `primerTemaDe`, con versiones equivocadas escritas a propósito;
- **Cambio:** el 1d era `minutoDeInicio`, que recorría dos veces (`duracion p1` en `Tanda`). Se cambió por `primerTemaDe`, de un solo recorrido.
