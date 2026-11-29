# SOLUCIONES - Kit Pequeño Electricista (parcial, 5 ejercicios)

> Spoiler completo. Intentá primero `007-circuitos-parcial.md`. Es una solución posible: si tu `simplificar` es distinto, tu demo y tus lemas también.

&nbsp;

&nbsp;

&nbsp;

## Ejercicio 1

```haskell
conduce :: Circuito a -> Bool
conduce (Lampara _)      = True                              -- conduce.1
conduce Corte            = False                             -- conduce.2
conduce (Serie c1 c2)    = conduce c1 && conduce c2          -- conduce.3
conduce (Paralelo c1 c2) = conduce c1 || conduce c2          -- conduce.4

seEncienden :: Circuito a -> [a]
seEncienden (Lampara x)      = [x]
seEncienden Corte            = []
seEncienden (Serie c1 c2)    = if conduce c1 && conduce c2
                                 then seEncienden c1 ++ seEncienden c2
                                 else []
seEncienden (Paralelo c1 c2) = seEncienden c1 ++ seEncienden c2

quemar :: Eq a => a -> Circuito a -> Circuito a
quemar x (Lampara y)      = if x == y then Corte else Lampara y
quemar x Corte            = Corte
quemar x (Serie c1 c2)    = Serie (quemar x c1) (quemar x c2)
quemar x (Paralelo c1 c2) = Paralelo (quemar x c1) (quemar x c2)

simplificar :: Circuito a -> Circuito a
simplificar (Lampara x)      = Lampara x                                     -- simplificar.1
simplificar Corte            = Corte                                         -- simplificar.2
simplificar (Serie c1 c2)    = serie (simplificar c1) (simplificar c2)       -- simplificar.3
simplificar (Paralelo c1 c2) = paralelo (simplificar c1) (simplificar c2)    -- simplificar.4

serie :: Circuito a -> Circuito a -> Circuito a
serie Corte c2    = Corte                                    -- serie.1
serie c1    Corte = Corte                                    -- serie.2
serie c1    c2    = Serie c1 c2                              -- serie.3

paralelo :: Circuito a -> Circuito a -> Circuito a
paralelo Corte c2    = c2                                    -- paralelo.1
paralelo c1    Corte = c1                                    -- paralelo.2
paralelo c1    c2    = Paralelo c1 c2                        -- paralelo.3

caminoA :: Eq a => a -> Circuito a -> Maybe Camino
caminoA x (Lampara y)      = if x == y then Just [] else Nothing
caminoA x Corte            = Nothing
caminoA x (Serie c1 c2)    = elegir (caminoA x c1) (caminoA x c2)
caminoA x (Paralelo c1 c2) = elegir (caminoA x c1) (caminoA x c2)

elegir :: Maybe Camino -> Maybe Camino -> Maybe Camino
elegir (Just cs) _         = Just (Primera : cs)
elegir Nothing   (Just cs) = Just (Segunda : cs)
elegir Nothing   Nothing   = Nothing
```

Trampas:
- **`seEncienden`, caso `Serie`:** si una parte no conduce, no se prende **ninguna** lámpara de la serie, tampoco las de la parte que sí conduce. `seEncienden (Serie (Lampara "x") Corte) = []` lo muestra.
- **`simplificar`:** las reglas se aplican sobre las partes **ya simplificadas**. Si se mira la parte original, `Serie (Paralelo Corte Corte) (Lampara "x")` queda `Serie Corte (Lampara "x")` en vez de `Corte`, y no se cumple que no quede ninguna serie con un corte.
- **`serie` y `paralelo`:** las ecuaciones se pisan, porque Haskell prueba en orden. Hay que tenerlo en cuenta al plantear los casos de los lemas.

## Ejercicio 2

```
PROP: ¿ conduce . simplificar = conduce ?
DEM:
Por principio de extensionalidad, es equivalente decir
    ¿ para todo c. (conduce . simplificar) c = conduce c ?
Por def. de (.), es equivalente decir
    ¿ para todo c. conduce (simplificar c) = conduce c ?
Sea c :: Circuito a.
Por principio de inducción estructural, sobre la estructura de c.

casoBase1) c = Lampara x
  TI) ¿ conduce (simplificar (Lampara x)) = conduce (Lampara x) ?

casoBase2) c = Corte
  TI) ¿ conduce (simplificar Corte) = conduce Corte ?

casoInductivo1) c = Serie c1 c2
  HI1) ¡ conduce (simplificar c1) = conduce c1 !
  HI2) ¡ conduce (simplificar c2) = conduce c2 !
  TI)  ¿ conduce (simplificar (Serie c1 c2)) = conduce (Serie c1 c2) ?

casoInductivo2) c = Paralelo c1 c2
  HI1) ¡ conduce (simplificar c1) = conduce c1 !
  HI2) ¡ conduce (simplificar c2) = conduce c2 !
  TI)  ¿ conduce (simplificar (Paralelo c1 c2)) = conduce (Paralelo c1 c2) ?

DEMO:

casoBase1)
LI)  conduce (simplificar (Lampara x))
=                                                   (simplificar.1)
     conduce (Lampara x)
Llegué al LD.
VALE ESTE CASO

casoBase2)
LI)  conduce (simplificar Corte)
=                                                   (simplificar.2)
     conduce Corte
Llegué al LD.
VALE ESTE CASO

casoInductivo1)
LI)  conduce (simplificar (Serie c1 c2))
=                                                   (simplificar.3)
     conduce (serie (simplificar c1) (simplificar c2))
=                                                   (LEMA-SERIE, con simplificar c1 y simplificar c2)
     conduce (simplificar c1) && conduce (simplificar c2)
=                                                   (HI1)
     conduce c1 && conduce (simplificar c2)
=                                                   (HI2)
     conduce c1 && conduce c2
LD)  conduce (Serie c1 c2)
=                                                   (conduce.3)
     conduce c1 && conduce c2
VALE ESTE CASO

casoInductivo2)
LI)  conduce (simplificar (Paralelo c1 c2))
=                                                   (simplificar.4)
     conduce (paralelo (simplificar c1) (simplificar c2))
=                                                   (LEMA-PARALELO, con simplificar c1 y simplificar c2)
     conduce (simplificar c1) || conduce (simplificar c2)
=                                                   (HI1)
     conduce c1 || conduce (simplificar c2)
=                                                   (HI2)
     conduce c1 || conduce c2
LD)  conduce (Paralelo c1 c2)
=                                                   (conduce.4)
     conduce c1 || conduce c2
VALE ESTE CASO

La propiedad vale.
```

### Lemas

`serie` y `paralelo` no son recursivas: sus lemas salen **por casos**, sin inducción. Los casos siguen el orden de las ecuaciones y son exhaustivos y disjuntos.

```
LEMA-SERIE) ¿ para todo c1. para todo c2. conduce (serie c1 c2) = conduce c1 && conduce c2 ?
DEM:
Sea c1 :: Circuito a, c2 :: Circuito a.
Por casos:
  C1) c1 = Corte
  C2) c1 distinto de Corte y c2 = Corte
  C3) c1 distinto de Corte y c2 distinto de Corte

C1)
LI)  conduce (serie Corte c2)
=                                                   (serie.1)
     conduce Corte
=                                                   (conduce.2)
     False
LD)  conduce Corte && conduce c2
=                                                   (conduce.2)
     False && conduce c2
=                                                   (def. &&)
     False
VALE ESTE CASO

C2)
LI)  conduce (serie c1 Corte)
=                                                   (serie.2, porque c1 es distinto de Corte)
     conduce Corte
=                                                   (conduce.2)
     False
LD)  conduce c1 && conduce Corte
=                                                   (conduce.2)
     conduce c1 && False
conduce c1 es True o False (conduce termina en todo circuito finito). Por casos:
  - conduce c1 = True:   True && False  =  False   (def. &&)
  - conduce c1 = False:  False && False =  False   (def. &&)
En los dos casos da False.
VALE ESTE CASO

C3)
LI)  conduce (serie c1 c2)
=                                                   (serie.3, porque ninguno es Corte)
     conduce (Serie c1 c2)
=                                                   (conduce.3)
     conduce c1 && conduce c2
Llegué al LD.
VALE ESTE CASO

El lema vale.
```

```
LEMA-PARALELO) ¿ para todo c1. para todo c2. conduce (paralelo c1 c2) = conduce c1 || conduce c2 ?
DEM:
Sea c1 :: Circuito a, c2 :: Circuito a.
Por casos:
  C1) c1 = Corte
  C2) c1 distinto de Corte y c2 = Corte
  C3) c1 distinto de Corte y c2 distinto de Corte

C1)
LI)  conduce (paralelo Corte c2)
=                                                   (paralelo.1)
     conduce c2
LD)  conduce Corte || conduce c2
=                                                   (conduce.2)
     False || conduce c2
=                                                   (def. ||)
     conduce c2
VALE ESTE CASO

C2)
LI)  conduce (paralelo c1 Corte)
=                                                   (paralelo.2, porque c1 es distinto de Corte)
     conduce c1
LD)  conduce c1 || conduce Corte
=                                                   (conduce.2)
     conduce c1 || False
Por casos sobre conduce c1:
  - conduce c1 = True:   True || False  = True     (def. ||)
  - conduce c1 = False:  False || False = False    (def. ||)
En los dos casos da conduce c1.
VALE ESTE CASO

C3)
LI)  conduce (paralelo c1 c2)
=                                                   (paralelo.3)
     conduce (Paralelo c1 c2)
=                                                   (conduce.4)
     conduce c1 || conduce c2
Llegué al LD.
VALE ESTE CASO

El lema vale.
```

`x && False = False` no sale de la definición de `&&`, que mira solo el primer argumento. Por eso el caso C2 abre `conduce c1`. Escribir "por def. de &&" directo es justificar con algo que la definición no dice: "Falta justif".

## Ejercicio 3

```haskell
foldCircuito :: (a -> b) -> b -> (b -> b -> b) -> (b -> b -> b) -> Circuito a -> b
foldCircuito l c s p (Lampara x)      = l x
foldCircuito l c s p Corte            = c
foldCircuito l c s p (Serie c1 c2)    = s (foldCircuito l c s p c1) (foldCircuito l c s p c2)
foldCircuito l c s p (Paralelo c1 c2) = p (foldCircuito l c s p c1) (foldCircuito l c s p c2)

recCircuito :: (a -> b) -> b -> (Circuito a -> b -> Circuito a -> b -> b)
            -> (Circuito a -> b -> Circuito a -> b -> b) -> Circuito a -> b
recCircuito l c s p (Lampara x)      = l x
recCircuito l c s p Corte            = c
recCircuito l c s p (Serie c1 c2)    = s c1 (recCircuito l c s p c1) c2 (recCircuito l c s p c2)
recCircuito l c s p (Paralelo c1 c2) = p c1 (recCircuito l c s p c1) c2 (recCircuito l c s p c2)
```

## Ejercicio 4

```haskell
conduce' :: Circuito a -> Bool
conduce' = foldCircuito (const True) False (&&) (||)

seEncienden' :: Circuito a -> [a]
seEncienden' = recCircuito (\x -> [x]) []
                           (\c1 h1 c2 h2 -> if conduce c1 && conduce c2 then h1 ++ h2 else [])
                           (\_ h1 _ h2 -> h1 ++ h2)

quemar' :: Eq a => a -> Circuito a -> Circuito a
quemar' x = foldCircuito (\y -> if x == y then Corte else Lampara y) Corte Serie Paralelo

simplificar' :: Circuito a -> Circuito a
simplificar' = foldCircuito Lampara Corte serie paralelo

caminoA' :: Eq a => a -> Circuito a -> Maybe Camino
caminoA' x = foldCircuito (\y -> if x == y then Just [] else Nothing) Nothing elegir elegir
```

- **`simplificar'`:** queda como un `fold` con los constructores base y los dos auxiliares del ej. 1. Si el ej. 1 no tenía auxiliares, acá aparecen como lambdas con `case`.
- **`seEncienden'`:** es la única que necesita `rec`, porque mira si conducen las partes originales. También sale con un `fold` que devuelva un par `(Bool, [a])`.

## Ejercicio 5

```haskell
imprescindibles :: Eq a => Circuito a -> [a]
imprescindibles c = filter (\x -> conduce c && not (conduce (quemar x c))) (lamparas c)

planilla :: Eq a => Circuito a -> [(a, Bool)]
planilla c = map (\x -> (x, elem x (seEncienden c))) (lamparas c)
```

## Qué mira la corrección

| Inciso | Error típico | Marca probable | Letra probable |
|---|---|---|---|
| 1b | en `Serie`, prender las lámparas de la parte que conduce aunque la otra no conduzca | da mal | R |
| 1d | aplicar las reglas sobre las partes originales | "El análisis debe ser sobre la rec." | R- (Recetas, 1d) |
| 1d | olvidar `paralelo Corte Corte` (sale con la primera regla) | da mal | R+ |
| 2 · lema | casos de `serie` que no son disjuntos (`c2 = Corte` sin excluir `c1 = Corte`) | "No son disjuntos" | R+ |
| 2 · lema | `conduce c1 && False = False` "por def." | "Falta justif" | B- |
| 2 · lema | demostrar el lema por inducción en vez de por casos | "No hace falta inducción" | B- |
| 4 | `simplificar'` con `rec` | "¿Por qué no foldCircuito?" | B- |
| 5a | no contemplar el circuito que no conduce | da mal | R+ |

Letras según `profe-calificador-pf/calibracion.md`.

Columnas de la grilla (las mismas 20 de Recetas):

```
1: a b c d e  ║  2: PL CB CI LE  ║  3: ET ED PT PD  ║  4: a b c d e  ║  5: a b
```

## Nota final

- **Nivel:** `parcial`, 5 ejercicios.
- **Forma:** tipo polimórfico, sin función en ningún constructor, con dos base (lámpara y corte) y dos binarios de semántica opuesta (`&&` y `||`). Ninguno es relleno: `Serie` corta todas sus lámparas si una parte no conduce, y `Paralelo` no.
- **Tono:** instructivo técnico de un kit escolar, numerado y con advertencia.
- **Mecánica de cada parcial real:**
  - de MultiSet y Acueductos: `eval . simp = eval` con un lema por auxiliar, por casos;
  - de Calabozos: el tipo con parámetro y el camino con `Maybe`.
- **Verificado con `runghc`:**
  - todos los ejemplos;
  - las reescrituras contra las explícitas;
  - la propiedad sobre 9 circuitos;
  - los dos lemas sobre todas las combinaciones de 7 circuitos;
  - que `seEncienden . simplificar = seEncienden` también vale en esos casos (sirve como segunda demo de práctica, más larga).
