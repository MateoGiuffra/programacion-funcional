# SOLUCIONES - La Mudanza (dificil, 4 ejercicios)

> Spoiler completo. Intentá primero `005-mudanza-dificil.md`. Es una solución posible: si tu ej. 1 es distinto, tu demo también.

&nbsp;

&nbsp;

&nbsp;

## Ejercicio 1

```haskell
rotos :: Kilos -> Mudanza -> [Objeto]
rotos e (Cosa _ _)   = []                                          -- rotos.1
rotos e (Caja _ m)   = rotos e m                                   -- rotos.2
rotos e (Fragil p m) = if p e then rotos e m else objetos m        -- rotos.3
rotos e (Pila m1 m2) = rotos (e + pesoTotal m2) m1 ++ rotos e m2   -- rotos.4

queLlega :: Kilos -> Mudanza -> Maybe Mudanza
queLlega e (Cosa o k)   = Just (Cosa o k)
queLlega e (Caja r m)   = fmap (Caja r) (queLlega e m)
queLlega e (Fragil p m) = if p e then fmap (Fragil p) (queLlega e m) else Nothing
queLlega e (Pila m1 m2) = apilar (queLlega (e + pesoTotal m2) m1) (queLlega e m2)

apilar :: Maybe Mudanza -> Maybe Mudanza -> Maybe Mudanza
apilar Nothing   my        = my
apilar mx        Nothing   = mx
apilar (Just m1) (Just m2) = Just (Pila m1 m2)

dondeEsta :: Objeto -> Mudanza -> Maybe [Rotulo]
dondeEsta x (Cosa o _)   = if x == o then Just [] else Nothing
dondeEsta x (Caja r m)   = fmap (r:) (dondeEsta x m)
dondeEsta x (Fragil _ m) = dondeEsta x m
dondeEsta x (Pila m1 m2) = primero (dondeEsta x m1) (dondeEsta x m2)

primero :: Maybe a -> Maybe a -> Maybe a
primero Nothing my = my
primero mx      _  = mx

encajonar :: Rotulo -> Mudanza -> Mudanza
encajonar r (Cosa o k)   = Caja r (Cosa o k)                       -- encajonar.1
encajonar r (Caja s m)   = Caja s m                                -- encajonar.2
encajonar r (Fragil p m) = Fragil p (encajonar r m)                -- encajonar.3
encajonar r (Pila m1 m2) = Pila (encajonar r m1) (encajonar r m2)  -- encajonar.4
```

Trampas:
- **`rotos.4`:** lo de abajo recibe `e + pesoTotal m2`, con el peso de **arriba**. Sumar `pesoTotal m1`, o pasarle el peso a lo de arriba, es "Al revés". El ejemplo del vidrio debajo del ladrillo da `[]` con cualquiera de los dos errores. `rotos 0 flete` no los detecta: da `["copas"]` igual.
- **`rotos.3`:** el cartel mira el peso **encima** (`e`), no el peso propio. Si falla, se rompe **todo** lo de adentro: `objetos m`, no `rotos e m`.
- **`queLlega`, caso `Pila`:** el peso de arriba es el original, porque los pedazos pesan. Con el peso de lo que llega, el ejemplo del espejo daría `Just`.
- **`encajonar.2`:** no se entra a las cajas. Recursar adentro mete las ollas en una caja "LIVING" dentro de "COCINA" (el ejemplo con `cocina` lo detecta).

## Ejercicio 2

```
PROP: ¿ para todo r. para todo e. rotos e . encajonar r = rotos e ?
DEM:
Por principio de extensionalidad, es equivalente decir
    ¿ para todo r. para todo e. para todo m. (rotos e . encajonar r) m = (rotos e) m ?
Por def. de (.), en ambos lados, es equivalente decir
    ¿ para todo r. para todo e. para todo m. rotos e (encajonar r m) = rotos e m ?

rotos.4 llama a rotos con otro peso (e + pesoTotal m2): e no se puede fijar.
Queda dentro de las HI y las TI, y se fija recién dentro de cada caso.

Sea r :: Rotulo, m :: Mudanza.
Por principio de inducción estructural, sobre la estructura de m.

casoBase) m = Cosa o k
  TI) ¿ para todo e. rotos e (encajonar r (Cosa o k)) = rotos e (Cosa o k) ?

casoInductivo1) m = Caja s m1
  HI) ¡ para todo e. rotos e (encajonar r m1) = rotos e m1 !
  TI) ¿ para todo e. rotos e (encajonar r (Caja s m1)) = rotos e (Caja s m1) ?

casoInductivo2) m = Fragil p m1
  HI) ¡ para todo e. rotos e (encajonar r m1) = rotos e m1 !
  TI) ¿ para todo e. rotos e (encajonar r (Fragil p m1)) = rotos e (Fragil p m1) ?

casoInductivo3) m = Pila m1 m2
  HI1) ¡ para todo e. rotos e (encajonar r m1) = rotos e m1 !
  HI2) ¡ para todo e. rotos e (encajonar r m2) = rotos e m2 !
  TI)  ¿ para todo e. rotos e (encajonar r (Pila m1 m2)) = rotos e (Pila m1 m2) ?

DEMO:

casoBase) Sea e :: Kilos.
LI)  rotos e (encajonar r (Cosa o k))
=                                                   (encajonar.1)
     rotos e (Caja r (Cosa o k))
=                                                   (rotos.2)
     rotos e (Cosa o k)
Llegué al LD.
VALE ESTE CASO

casoInductivo1) Sea e :: Kilos.
LI)  rotos e (encajonar r (Caja s m1))
=                                                   (encajonar.2)
     rotos e (Caja s m1)
Llegué al LD. No hace falta la HI: encajonar no entra a las cajas.
VALE ESTE CASO

casoInductivo2) Sea e :: Kilos.
LI)  rotos e (encajonar r (Fragil p m1))
=                                                   (encajonar.3)
     rotos e (Fragil p (encajonar r m1))
=                                                   (rotos.3)
     if p e then rotos e (encajonar r m1) else objetos (encajonar r m1)
=                                                   (HI, con e)
     if p e then rotos e m1 else objetos (encajonar r m1)
=                                                   (LEMA-OBJ)
     if p e then rotos e m1 else objetos m1

LD)  rotos e (Fragil p m1)
=                                                   (rotos.3)
     if p e then rotos e m1 else objetos m1
VALE ESTE CASO

casoInductivo3) Sea e :: Kilos.
LI)  rotos e (encajonar r (Pila m1 m2))
=                                                   (encajonar.4)
     rotos e (Pila (encajonar r m1) (encajonar r m2))
=                                                   (rotos.4)
     rotos (e + pesoTotal (encajonar r m2)) (encajonar r m1) ++ rotos e (encajonar r m2)
=                                                   (LEMA-PESO)
     rotos (e + pesoTotal m2) (encajonar r m1) ++ rotos e (encajonar r m2)
=                                                   (HI1, con e + pesoTotal m2)
     rotos (e + pesoTotal m2) m1 ++ rotos e (encajonar r m2)
=                                                   (HI2, con e)
     rotos (e + pesoTotal m2) m1 ++ rotos e m2

LD)  rotos e (Pila m1 m2)
=                                                   (rotos.4)
     rotos (e + pesoTotal m2) m1 ++ rotos e m2
VALE ESTE CASO

La propiedad vale.
```

### Lemas

```
LEMA-PESO) ¿ para todo r. para todo m. pesoTotal (encajonar r m) = pesoTotal m ?
DEM:
Sea r :: Rotulo, m :: Mudanza.
Por principio de inducción estructural, sobre la estructura de m.

casoBase) m = Cosa o k
  TI) ¿ pesoTotal (encajonar r (Cosa o k)) = pesoTotal (Cosa o k) ?
casoInductivo1) m = Caja s m1
  HI) ¡ pesoTotal (encajonar r m1) = pesoTotal m1 !
  TI) ¿ pesoTotal (encajonar r (Caja s m1)) = pesoTotal (Caja s m1) ?
casoInductivo2) m = Fragil p m1
  HI) ¡ pesoTotal (encajonar r m1) = pesoTotal m1 !
  TI) ¿ pesoTotal (encajonar r (Fragil p m1)) = pesoTotal (Fragil p m1) ?
casoInductivo3) m = Pila m1 m2
  HI1) ¡ pesoTotal (encajonar r m1) = pesoTotal m1 !
  HI2) ¡ pesoTotal (encajonar r m2) = pesoTotal m2 !
  TI)  ¿ pesoTotal (encajonar r (Pila m1 m2)) = pesoTotal (Pila m1 m2) ?

DEMO:
casoBase)
LI)  pesoTotal (encajonar r (Cosa o k))
=                                                   (encajonar.1)
     pesoTotal (Caja r (Cosa o k))
=                                                   (pesoTotal.2)
     pesoTotal (Cosa o k)
VALE ESTE CASO

casoInductivo1)
LI)  pesoTotal (encajonar r (Caja s m1))
=                                                   (encajonar.2)
     pesoTotal (Caja s m1)
VALE ESTE CASO

casoInductivo2)
LI)  pesoTotal (encajonar r (Fragil p m1))
=                                                   (encajonar.3)
     pesoTotal (Fragil p (encajonar r m1))
=                                                   (pesoTotal.3)
     pesoTotal (encajonar r m1)
=                                                   (HI)
     pesoTotal m1
LD)  pesoTotal (Fragil p m1)
=                                                   (pesoTotal.3)
     pesoTotal m1
VALE ESTE CASO

casoInductivo3)
LI)  pesoTotal (encajonar r (Pila m1 m2))
=                                                   (encajonar.4)
     pesoTotal (Pila (encajonar r m1) (encajonar r m2))
=                                                   (pesoTotal.4)
     pesoTotal (encajonar r m1) + pesoTotal (encajonar r m2)
=                                                   (HI1)
     pesoTotal m1 + pesoTotal (encajonar r m2)
=                                                   (HI2)
     pesoTotal m1 + pesoTotal m2
LD)  pesoTotal (Pila m1 m2)
=                                                   (pesoTotal.4)
     pesoTotal m1 + pesoTotal m2
VALE ESTE CASO

El lema vale.
```

`LEMA-OBJ) ¿ para todo r. para todo m. objetos (encajonar r m) = objetos m ?` sale igual, cambiando `pesoTotal` por `objetos`, `+` por `++` y citando `objetos.N`.

## Ejercicio 3

```haskell
foldMudanza :: (Objeto -> Kilos -> b) -> (Rotulo -> b -> b) -> ((Kilos -> Bool) -> b -> b)
            -> (b -> b -> b) -> Mudanza -> b
foldMudanza c k f p (Cosa o n)   = c o n
foldMudanza c k f p (Caja r m)   = k r (foldMudanza c k f p m)
foldMudanza c k f p (Fragil q m) = f q (foldMudanza c k f p m)
foldMudanza c k f p (Pila m1 m2) = p (foldMudanza c k f p m1) (foldMudanza c k f p m2)

recMudanza :: (Objeto -> Kilos -> b) -> (Rotulo -> Mudanza -> b -> b)
           -> ((Kilos -> Bool) -> Mudanza -> b -> b)
           -> (Mudanza -> b -> Mudanza -> b -> b) -> Mudanza -> b
recMudanza c k f p (Cosa o n)   = c o n
recMudanza c k f p (Caja r m)   = k r m (recMudanza c k f p m)
recMudanza c k f p (Fragil q m) = f q m (recMudanza c k f p m)
recMudanza c k f p (Pila m1 m2) = p m1 (recMudanza c k f p m1) m2 (recMudanza c k f p m2)
```

## Ejercicio 4

```haskell
rotos' :: Kilos -> Mudanza -> [Objeto]
rotos' = flip (recMudanza (\_ _ _ -> [])
                          (\_ _ h e -> h e)
                          (\q m h e -> if q e then h e else objetos m)
                          (\_ h1 m2 h2 e -> h1 (e + pesoTotal m2) ++ h2 e))

queLlega' :: Kilos -> Mudanza -> Maybe Mudanza
queLlega' = flip (recMudanza (\o k _ -> Just (Cosa o k))
                             (\r _ h e -> fmap (Caja r) (h e))
                             (\q _ h e -> if q e then fmap (Fragil q) (h e) else Nothing)
                             (\_ h1 m2 h2 e -> apilar (h1 (e + pesoTotal m2)) (h2 e)))

dondeEsta' :: Objeto -> Mudanza -> Maybe [Rotulo]
dondeEsta' x = foldMudanza (\o _ -> if x == o then Just [] else Nothing)
                           (\r h -> fmap (r:) h)
                           (\_ h -> h)
                           primero

encajonar' :: Rotulo -> Mudanza -> Mudanza
encajonar' r = recMudanza (\o k -> Caja r (Cosa o k))
                          (\s m _ -> Caja s m)
                          (\q _ h -> Fragil q h)
                          (\_ h1 _ h2 -> Pila h1 h2)
```

- **`rotos'` y `queLlega'`:** el resultado del esquema es una función que espera el peso (`h e`). Como `rotos.4` cambia el peso, no alcanza con un `Kilos` fijo. Usan `rec` porque necesitan `m` (en `objetos m`) y `m2` (en `pesoTotal m2`).
- **`dondeEsta'`:** alcanza con `fold`. Con `rec` cabe la marca "¿Por qué no foldMudanza?".
- **`encajonar'`:** necesita `rec`, porque en `Caja` devuelve la caja **original**, no la procesada.

## Qué mira la corrección

| Inciso | Error típico | Marca probable | Letra probable |
|---|---|---|---|
| 1a | sumar el peso de lo de abajo a lo de arriba | "Al revés" | R |
| 1a | en `Fragil` que falla, `rotos e m` en vez de `objetos m` | "Se rompe todo" | R+ |
| 1b | los cuatro casos de dos `Maybe` mal combinados (pila con una parte vacía) | "¿Y si llega solo una?" | R a R- |
| 1d | entrar a las cajas | da mal | R- |
| 2 · planteo | `Sea e` antes de inducir: la HI1 no se puede usar con `e + pesoTotal m2` | paso inválido en CI | R- en CI |
| 2 · lema | falta `LEMA-PESO` o `LEMA-OBJ` | "Falta lema" | — |
| 4 | constructores pelados dentro de `flip (fold ...)` | "No tipa" | R-- |
| 4 | error del ej. 1 repetido | "Arrastra error" | R- a R-- |

Letras según `profe-calificador-pf/calibracion.md`.

Columnas de la grilla:

```
1: a b c d  ║  2: PL CB CI LE  ║  3: ET ED PT PD  ║  4: a b c d
```

## Nota final

- **Nivel:** `dificil`, 4 ejercicios, como Incidente y Acueductos.
- **Forma:** dos unarios de rol distinto (rótulo y cartel con predicado) y un binario ordenado. Sin constructor de relleno.
- **Tono:** crónica familiar en primera persona.
- **Mecánica de cada parcial real:**
  - de Incidente: el predicado sobre un acumulador y el parámetro que cambia en la recursión;
  - de Calabozos y Acueductos: el camino con `Maybe`;
  - de Recetas: las funciones dadas que leen los lemas.
  - Lo nuevo: el acumulador viene del **hermano** (lo que va arriba), no de lo que ya se recorrió.
- **Verificado con `runghc`:**
  - todos los ejemplos del enunciado;
  - las reescrituras contra las explícitas, en 5 mudanzas y pesos de 0 a 25;
  - la propiedad y los dos lemas sobre esos mismos casos.
