# Programación Funcional - Parcial - Recetas (enunciado PROPUESTO)

> Reconstruido a partir de tres resoluciones corregidas del mismo parcial (la propia y otras dos). **No es el enunciado original**: el impreso no aparece en ninguna foto. Cada parte lleva su nivel de certeza: **[seguro]** (se ve en las fotos o está confirmado), **[probable]** (se deduce de una resolución o de una corrección), **[adivinado]**.

## Base

Un restaurante que funciona a bordo de un barco quiere modelar sus recetas. Una receta puede ser un **ingrediente** (con su nombre, su peso en gramos y los sabores que aporta); una **mezcla** de dos preparaciones; un **montaje** de tres preparaciones; o un **sustituto**: una condición sobre sabores, una preparación original y una sustituta. En un `Sustituto` se usa **una sola** de las dos: la original si sus sabores cumplen la condición, y si no, la sustituta. (Que haya una descripción como esta, explicando `Sustituto`: **[seguro]**; la temática del restaurante-barco: **[probable]**; que las opciones se llamen "original" y "sustituto": **[probable]**; la redacción: **[adivinado]**.)

Los constructores y su orden, sus campos y las definiciones de los `type` son **[seguro]**. `saboresDe` venía dada y sus cuatro ecuaciones son **[seguro]**.

```haskell
type Nombre = String
type Gramos = Int
type Sabor  = String

data Receta = Ingrediente Nombre Gramos [Sabor]
            | Sustituto ([Sabor] -> Bool) Receta Receta
            | Mezcla Receta Receta
            | Montaje Receta Receta Receta

-- función ya dada
saboresDe :: Receta -> [Sabor]
saboresDe (Ingrediente _ _ ss) = ss                                            -- saboresDe.1
saboresDe (Sustituto _ r1 _)   = saboresDe r1                                  -- saboresDe.2
saboresDe (Mezcla r1 r2)       = saboresDe r1 ++ saboresDe r2                  -- saboresDe.3
saboresDe (Montaje r1 r2 r3)   = saboresDe r1 ++ saboresDe r2 ++ saboresDe r3  -- saboresDe.4
```

## Ejercicio 1 - Recursión explícita

Letras **a** a **e**: **[seguro]**.

**a)** `pesoTotal`, que describe los gramos totales de la receta. De un `Sustituto` solo cuenta la opción que efectivamente se usa. **[seguro]**

```haskell
pesoTotal :: Receta -> Gramos
pesoTotal = undefined
```

**b)** `escalarPorciones`, que dado `n` describe la receta con el peso de todos los ingredientes multiplicado por `n`. **[seguro]**

```haskell
escalarPorciones :: Int -> Receta -> Receta
escalarPorciones = undefined
```

**c)** `ingredientesDelNivel`, que dado `n` describe los nombres de los ingredientes que están en el nivel `n` (la raíz es el nivel 0). **[seguro]** En un `Sustituto` se consideran las dos opciones: **[seguro]**.

```haskell
ingredientesDelNivel :: Int -> Receta -> [Nombre]
ingredientesDelNivel = undefined
```

**d)** `preMezclar`, que describe la receta donde cada `Mezcla` que, una vez premezcladas sus partes, resulta ser de dos ingredientes, se reemplaza por un único ingrediente: ambos nombres unidos, la suma de los gramos y los sabores de ambos. **[seguro]** El nombre es `n1 ++ " + " ++ n2`: **[seguro]**.

```haskell
preMezclar :: Receta -> Receta
preMezclar = undefined
```

**e)** `resolverSustitutos`, que describe la receta sin `Sustituto`: cada uno se reemplaza por la opción que le corresponde (resuelta a su vez). **[seguro]** El nombre: **[seguro]**.

```haskell
resolverSustitutos :: Receta -> Receta
resolverSustitutos = undefined
```

## Ejercicio 2 - Demostración

**[seguro]**

```
¿ para todo n. pesoTotal . escalarPorciones n = (*n) . pesoTotal ?
```

El caso `Montaje` se plantea (HI y TI), pero no se pide desarrollarlo. **[seguro]**

## Ejercicio 3 - Esquemas

Dar el tipo y la definición de los esquemas de recursión estructural y primitiva para `Receta`. **[seguro]** El enunciado no fijaba los nombres.

## Ejercicio 4 - Reescritura

Redefinir las funciones del ejercicio 1 (**a** a **e**) sin recursión explícita, usando los esquemas. **[seguro]**

## Ejercicio 5

Definir las siguientes funciones **sin recursión explícita**. Se pueden usar las siguientes funciones: **[seguro]**

```haskell
compare :: Ord a => a -> a -> Ordering
sortBy  :: (a -> a -> Ordering) -> [a] -> [a]     -- Data.List
groupBy :: (a -> a -> Bool) -> [a] -> [[a]]       -- Data.List
lookup  :: Eq a => a -> [(a, b)] -> Maybe b      -- Prelude
```

**a)** `listaDeCompras`, que describe cuántos gramos de cada ingrediente hacen falta para la receta, sin nombres repetidos. Letra y tipo: **[seguro]**. Los gramos de nombres repetidos se suman y el resultado está ordenado por nombre: **[seguro]**. En un `Sustituto` no se distingue entre original y sustituto: se incluyen los ingredientes de ambas opciones, ya que no se sabe de antemano cuál se va a usar.

```haskell
listaDeCompras :: Receta -> [(Nombre, Gramos)]
listaDeCompras = undefined
```

**b)** `alcanzaLaDespensa`, que indica si en la despensa hay cantidad suficiente de **cada** ingrediente que requiere la receta. Se debe usar `listaDeCompras`: **[probable]**. Letra, tipo y orden de los parámetros: **[seguro]**.

```haskell
alcanzaLaDespensa :: [(Nombre, Gramos)] -> Receta -> Bool
alcanzaLaDespensa = undefined
```

---

## Pendiente de definir

Cosas del enunciado que todavía no se pueden confirmar:

| Dónde | Qué falta | Hoy está como |
|---|---|---|
| Base | Redacción exacta de la descripción | **[adivinado]** |
| Base | Temática: restaurante que es un barco | **[probable]** |
| Base | Que las opciones de un `Sustituto` se llamen "original" y "sustituto" | **[probable]** |
| 5b | ¿El enunciado exigía usar `listaDeCompras` en `alcanzaLaDespensa`? | sí **[probable]** |
| Todo | Ejemplos del enunciado: había, pero no se recuerdan | faltan |
| Todo | Puntajes del enunciado y mínimo para aprobar | no se conocen; el criterio por letras está inferido en `06-criterio-de-correccion.md` |
