# Enunciado (parcial rendido 2026-11-26)

<!-- falta: ninguna de las 9 fotos contiene el enunciado impreso; todas son hojas manuscritas del usuario con marcas del profe. -->

El enunciado completo (consignas, tipos de datos, ejemplos, notacion de demostracion) NO esta en las fotos.

## Lo que se puede inferir de la resolucion (no es transcripcion del enunciado)

Dominio: recetas. Constructores usados en los patrones del usuario: `Ingrediente n g ss`, `Sustituto f r1 r2`, `Mezcla r1 r2`, `Montaje r1 r2 r3`. Tipos que aparecen en las firmas escritas: `Receta`, `Gramos`, `Sabor`, `Nombre`.

```haskell
-- Reconstruccion parcial [?], inferida de la resolucion del usuario
data Receta = Ingrediente Nombre Gramos [Sabor]
            | Sustituto ([Sabor] -> Bool) Receta Receta   -- [?] firma de f vista en reemSust
            | Mezcla Receta Receta
            | Montaje Receta Receta Receta
```

Ejercicios inferidos por los titulos del usuario (fotos 01-09):
- 1) a) `pesoTotal :: Receta -> Gramos`; b) `escalarPorciones :: Int -> Receta -> Receta`; e) `resolverSustituidos` (`rS`), `preMezclar` (`pM`) e `ingredientesDelNivel` (`IDN`, usa `esCeroE`). [?] las letras c) y d) no se identifican.
- 2) Demostrar por extensionalidad + induccion estructural: `pesoTotal . escalarPorciones n = (* n) . pesoTotal`.
- 3) `foldRec` y `recRec` (tipos escritos por el usuario).
- 4) Reescribir con esquemas: `pesoTotal`, `escalarPorciones`, `IDN`, `pM`, `rS`.
- 5) `alcanzaLaDespensa` y `listaDeCompras`.
