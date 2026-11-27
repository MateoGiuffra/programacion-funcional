# Programación Funcional - Parcial - Recetas (enunciado PROPUESTO)

> Reconstruido a partir de dos resoluciones corregidas del mismo parcial (la propia y la de otra persona). **No es el enunciado original.** Cada parte lleva su nivel de certeza: **[seguro]** (se ve en las fotos), **[probable]** (se deduce de la resolución o de una corrección), **[adivinado]**.

## Base

Una pastelería quiere modelar sus recetas. Una receta puede ser un **ingrediente** (con su nombre, su peso en gramos y los sabores que aporta); una **mezcla** de dos preparaciones; un **montaje** de tres preparaciones; o un **sustituto**: dos preparaciones alternativas y una condición sobre sabores. En un sustituto se usa **una sola** de las dos: la primera si sus sabores cumplen la condición, y si no, la segunda. (Que haya una descripción como esta, explicando `Sustituto`: **[seguro]**; la redacción y la temática de pastelería: **[adivinado]**.)

Los nombres de constructores y sus campos son **[seguro]**; los `type` son **[probable]**. `saboresDe` venía dada: **[seguro]**; su definición exacta: **[adivinado]**.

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
saboresDe (Ingrediente _ _ ss) = ss                                        -- saboresDe.1
saboresDe (Sustituto f r1 r2)  = if f (saboresDe r1) then saboresDe r1
                                                     else saboresDe r2     -- saboresDe.2
saboresDe (Mezcla r1 r2)       = saboresDe r1 ++ saboresDe r2              -- saboresDe.3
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

**c)** `ingredientesDelNivel`, que dado `n` describe los nombres de los ingredientes que están a profundidad `n` (la raíz es el nivel 0). **[seguro]**

```haskell
ingredientesDelNivel :: Int -> Receta -> [Nombre]
ingredientesDelNivel = undefined
```

**d)** `preMezclar`, que describe la receta donde cada `Mezcla` de dos ingredientes se reemplaza por un único ingrediente: nombre `n1 ++ " + " ++ n2`, la suma de los gramos y los sabores de ambos. Los operandos tienen que estar premezclados antes de decidir. **[seguro]**

```haskell
preMezclar :: Receta -> Receta
preMezclar = undefined
```

**e)** `resolverSustituidos`, que describe la receta sin `Sustituto`: cada uno se reemplaza por la opción que le corresponde (resuelta a su vez). **[seguro]**

```haskell
resolverSustituidos :: Receta -> Receta
resolverSustituidos = undefined
```

## Ejercicio 2 - Demostración

**[seguro]**

```
¿ para todo n. pesoTotal . escalarPorciones n = (*n) . pesoTotal ?
```

## Ejercicio 3 - Esquemas

Dar el tipo y la definición de `foldReceta` y `recReceta` (recursión estructural y primitiva). **[seguro]** (en la resolución figuran como `foldRec` y `recRec`).

## Ejercicio 4 - Reescritura

Redefinir las funciones del ejercicio 1 sin recursión explícita, usando los esquemas. **[seguro]**

## Ejercicio 5

Definir las siguientes funciones **sin recursión explícita**. Se pueden usar las siguientes funciones: **[seguro]** (las firmas son las estándar de Haskell).

```haskell
compare :: Ord a => a -> a -> Ordering
sort    :: Ord a => [a] -> [a]                    -- Data.List
groupBy :: (a -> a -> Bool) -> [a] -> [[a]]       -- Data.List
```

**a)** `listaDeCompras`, que describe cuántos gramos de cada ingrediente hacen falta para la receta, sin nombres repetidos. Letra y tipo: **[seguro]**. Que sume repetidos: **[probable]**. Que esté ordenada por nombre: **[adivinado]**.

```haskell
listaDeCompras :: Receta -> [(Nombre, Gramos)]
listaDeCompras = undefined
```

**b)** `alcanzaLaDespensa`, que indica si en la despensa hay cantidad suficiente de **cada** ingrediente que requiere la receta. Se debe usar `listaDeCompras`. Letra, tipo y orden de los parámetros: **[seguro]**.

```haskell
alcanzaLaDespensa :: [(Nombre, Gramos)] -> Receta -> Bool
alcanzaLaDespensa = undefined
```
