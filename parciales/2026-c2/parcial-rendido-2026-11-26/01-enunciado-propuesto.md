# Programación Funcional - Parcial - Recetas (enunciado PROPUESTO)

> Reconstruido a partir de tres resoluciones corregidas del mismo parcial (la propia y otras dos). **No es el enunciado original**: el impreso no aparece en ninguna foto. Cada parte lleva su nivel de certeza: **[seguro]** (se ve en las fotos o está confirmado), **[probable]** (se deduce de una resolución o de una corrección), **[adivinado]**.

## Base

Una pastelería quiere modelar sus recetas. Una receta puede ser un **ingrediente** (con su nombre, su peso en gramos y los sabores que aporta); una **mezcla** de dos preparaciones; un **montaje** de tres preparaciones; o un **sustituto**: una condición sobre sabores, una preparación original y una alternativa. En un sustituto se usa **una sola** de las dos: la original si sus sabores cumplen la condición, y si no, la alternativa. (Que haya una descripción como esta, explicando `Sustituto`: **[seguro]**; que las opciones sean "original" y "alternativa": **[probable]**; la redacción y la temática de pastelería: **[adivinado]**.)

Los constructores, sus campos y los nombres `Nombre`, `Gramos` y `Sabor` son **[seguro]**; el orden de los constructores y las definiciones de los `type` son **[probable]**. `saboresDe` venía dada: **[seguro]**; sus ecuaciones 1, 3 y 4: **[probable]**; la ecuación 2 (los sabores de un sustituto son los de la original, sin mirar la condición): **[probable]**.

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

**c)** `ingredientesDelNivel`, que dado `n` describe los nombres de los ingredientes que están en el nivel `n` (la raíz es el nivel 0). **[seguro]** Que en un `Sustituto` se consideren las dos opciones: **[probable]**.

```haskell
ingredientesDelNivel :: Int -> Receta -> [Nombre]
ingredientesDelNivel = undefined
```

**d)** `preMezclar`, que describe la receta donde cada `Mezcla` que, una vez premezcladas sus partes, resulta ser de dos ingredientes, se reemplaza por un único ingrediente: ambos nombres unidos, la suma de los gramos y los sabores de ambos. **[seguro]** El nombre exacto `n1 ++ " + " ++ n2`: **[probable]**.

```haskell
preMezclar :: Receta -> Receta
preMezclar = undefined
```

**e)** `resolverSustituidos`, que describe la receta sin `Sustituto`: cada uno se reemplaza por la opción que le corresponde (resuelta a su vez). **[seguro]** El nombre: **[probable]** (también aparece como `resolverSustitutos`).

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

Dar el tipo y la definición de `foldReceta` y `recReceta` (recursión estructural y primitiva). **[seguro]** Los nombres exactos: **[probable]** (en las resoluciones figuran abreviados).

## Ejercicio 4 - Reescritura

Redefinir las funciones del ejercicio 1 (**a** a **e**) sin recursión explícita, usando los esquemas. **[seguro]**

## Ejercicio 5

Definir las siguientes funciones **sin recursión explícita**. Se pueden usar las siguientes funciones: **[seguro]**

```haskell
compare :: Ord a => a -> a -> Ordering
sortBy  :: (a -> a -> Ordering) -> [a] -> [a]     -- Data.List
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

---

## Pendiente de definir

Cosas del enunciado que todavía no se pueden confirmar:

| Dónde | Qué falta | Hoy está como |
|---|---|---|
| Base | Qué hace `saboresDe` en un `Sustituto`: ¿siempre la original, o la que elige la condición? | la original **[probable]** |
| Base | Definición de las demás ecuaciones de `saboresDe` | **[probable]** |
| Base | Definiciones de `type` y orden de los constructores | **[probable]** |
| Base | Redacción de la descripción y temática (pastelería) | **[adivinado]** |
| Base | Que las opciones de un `Sustituto` se llamen "original" y "alternativa" | **[probable]** |
| 1c | `ingredientesDelNivel` en un `Sustituto`: ¿recorre las dos opciones o solo la usada? | las dos **[probable]** |
| 1d | Separador exacto del nombre en `preMezclar` | `" + "` **[probable]** |
| 1e | Nombre: `resolverSustituidos` o `resolverSustitutos` | `resolverSustituidos` **[probable]** |
| 3 | Nombres de los esquemas (`foldReceta` / `recReceta`) | **[probable]** |
| 5a | `listaDeCompras`: ¿suma los gramos de nombres repetidos? | sí **[probable]** |
| 5a | `listaDeCompras`: ¿tiene que ir ordenada por nombre? | sí **[adivinado]** |
| Todo | Ejemplos del enunciado (`ej1`, resultados esperados) | no hay |
| Todo | Puntajes y criterio de aprobación | no hay |
