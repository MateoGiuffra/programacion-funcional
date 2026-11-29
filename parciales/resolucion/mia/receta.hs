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


-- a
pesoTotal :: Receta -> Gramos
pesoTotal (Ingrediente n g ss) = g
pesoTotal (Sustituto f r1 r2) = if f (saboresDe r1)
                                    then pesoTotal r1 
                                    else pesoTotal r2
pesoTotal (Mezcla r1 r2) = pesoTotal r1 + pesoTotal r2
pesoTotal (Montaje r1 r2 r3) = pesoTotal r1 + pesoTotal r2 + pesoTotal r3

-- b
escalarPorciones :: Int -> Receta -> Receta
escalarPorciones k (Ingrediente n g ss) = Ingrediente n (g*k) ss
escalarPorciones k (Sustituto f r1 r2) = Sustituto f (escalarPorciones k r1) (escalarPorciones k r2)
escalarPorciones k (Mezcla r1 r2) = Mezcla (escalarPorciones k r1) (escalarPorciones k r2)
escalarPorciones k (Montaje r1 r2 r3) = Montaje (escalarPorciones k r1) (escalarPorciones k r2) (escalarPorciones k r3)

-- c
ingredientesDelNivel :: Int -> Receta -> [Nombre]
ingredientesDelNivel l (Ingrediente n g ss) = esCeroEn l ss
ingredientesDelNivel l (Sustituto f r1 r2) = esCeroEn l ((ingredientesDelNivel (l - 1) r1) ++ (ingredientesDelNivel (l - 1) r2))
ingredientesDelNivel l (Mezcla r1 r2) = esCeroEn l ((ingredientesDelNivel (l - 1) r1) ++ (ingredientesDelNivel (l - 1) r2))
ingredientesDelNivel l (Montaje r1 r2 r3) = esCeroEn l ((ingredientesDelNivel (l - 1) r1) ++ (ingredientesDelNivel (l - 1) r2) ++ (ingredientesDelNivel (l - 1) r3))

esCeroEn :: Int -> [Nombre] -> [Nombre] 
esCeroEn 0 xs = xs
esCeroEn _ _ = []

-- d
preMezclar :: Receta -> Receta
preMezclar (Ingrediente n g ss) = Ingrediente n g ss 
preMezclar (Sustituto f r1 r2) = Sustituto f (preMezclar r1) (preMezclar r2)
preMezclar (Mezcla r1 r2) = mezclar (preMezclar r1) (preMezclar r2)
preMezclar (Montaje r1 r2 r3) = Montaje (preMezclar r1) (preMezclar r2) (preMezclar r3)

mezclar :: Receta -> Receta -> Receta
mezclar (Ingrediente n1 g1 ss1) (Ingrediente n2 g2 ss2) = Ingrediente (n1 ++ " + " ++ n2) (g1 + g2) (ss1 ++ ss2)
mezclar r1 r2 = Mezcla r1 r2

-- e
resolverSustitutos :: Receta -> Receta
resolverSustitutos (Ingrediente n g ss) = Ingrediente n g ss
resolverSustitutos (Sustituto fs r1 r2) = if f (saboresDe (resolverSustitutos r1))
                                            then resolverSustitutos r1
                                            else resolverSustitutos r2
resolverSustitutos (Mezcla r1 r2) = Mezcla (resolverSustitutos r1) (resolverSustitutos r2)
resolverSustitutos (Montaje r1 r2 r3) = Montaje (resolverSustitutos r1) (resolverSustitutos r2) (resolverSustitutos r3)

-- 2 DEMO
-- planteo
prop: ¿ para todo n. pesoTotal . escalarPorciones n = (*n) . pesoTotal ?
Por ppio de extensionalidad sobre r, quiero demostrar que:
¿ para todo n. para todo r. (pesoTotal . escalarPorciones n) r = ((*n) . pesoTotal) r ?
Por def de (.), es equivalente decir que:
¿ para todo n. para todo r. pesoTotal (escalarPorciones n r) = (*n) (pesoTotal r) ?
Por conmutatividad del (*), es equivalente decir que:
¿ para todo r. pesoTotal (escalarPorciones n r) = n * (pesoTotal r) ?
Sea r :: Receta, n :: Int, por ppio de induccion estructural sobre la estructura de r:

CB)  r = Ingrediente n g ss
    ¿pesoTotal (escalarPorciones n (Ingrediente no g ss) = n * (pesoTotal (Ingrediente no g ss)?

CI1) r = Sustituto fs r1 r2
    HI1) ¡pesoTotal (escalarPorciones n r1) = n * (pesoTotal r1)!
    HI2) ¡pesoTotal (escalarPorciones n r2) = n * (pesoTotal r2)!
    TI) ¿pesoTotal (escalarPorciones n (Sustituto fs r1 r2)) = n * (pesoTotal (Sustituto fs r1 r2))?

CI2) r = Mezcla r1 r2
    HI1) ¡pesoTotal (escalarPorciones n r1) = n * (pesoTotal r1)!
    HI2) ¡pesoTotal (escalarPorciones n r2) = n * (pesoTotal r2)!
    TI) ¿pesoTotal (escalarPorciones n (Mezcla r1 r2)) = n * (pesoTotal (Mezcla r1 r2))?

CI3) r = Montaje r1 r2 r3
    HI1) ¡pesoTotal (escalarPorciones n r1) = n * (pesoTotal r1)!
    HI2) ¡pesoTotal (escalarPorciones n r2) = n * (pesoTotal r2)!
    HI3) ¡pesoTotal (escalarPorciones n r3) = n * (pesoTotal r3)!
    TI) ¿pesoTotal (escalarPorciones n (Montaje r1 r2 r3)) = n * (pesoTotal (Montaje r1 r2 r3))?


CB)
LI)
    pesoTotal (escalarPorciones n (Ingrediente no g ss)
=                                                       escalarPorciones.1
    pesoTotal (Ingrediente no (g * n) ss)                                    
=                                                       pesoTotal.1
    g * n
LD)
    n * (pesoTotal (Ingrediente no g ss))
=                                           pesoTotal.1
    n * g
=                                           conmutatividad
    g * n
Vale para este caso

CI2)
LI)
    pesoTotal (escalarPorciones n (Mezcla r1 r2))
=                                               escalarPorciones.3
    pesoTotal (Mezcla (escalarPorciones n r1) (escalarPorciones n r2))
=                                               pesoTotal.3
    pesoTotal (escalarPorciones n r1) + pesoTotal (escalarPorciones n r2)
=                                                HI1 y HI2
    n * (pesoTotal r1) + n * (pesoTotal r2)

LD)
    n * (pesoTotal (Mezcla r1 r2))
=                                   pesoTotal.3
    n * (pesoTotal r1 + pesoTotal r2)
=                                   distributiva
    n * (pesoTotal r1) + n * (pesoTotal r2)
Vale para este caso. 

-- lo salteo

-- CI1)
-- LI)
--     pesoTotal (escalarPorciones n (Sustituto fs r1 r2))
-- =                                                       escalarPorciones.2
--     pesoTotal (Sustituto f (escalarPorciones n r1) (escalarPorciones n r2))
-- =                                                       pesoTotal.2
--     if f (saboresDe (escalarPorciones n r1))
--         then pesoTotal (escalarPorciones n r1)
--         else pesoTotal (escalarPorciones n r2)
    
-- LD)
--     n * (pesoTotal (Sustituto fs r1 r2))
-- =                                       pesoTotal.2
--     n * (if f (saboresDe r1)
--             then pesoTotal r1
--             else pesoTotal r2)

-- ej 3
foldRec :: (Nombre -> Gramos -> [Sabor] -> b) -> (([Sabor] -> Bool) -> b -> b -> b) -> (b -> b -> b) -> (b -> b -> b -> b) -> Receta -> b
foldRec i s mz mj (Ingrediente n g ss) = i n g ss                                            
foldRec i s mz mj (Sustituto f r1 r2)  = s f (foldRec i s mz mj r1) (foldRec i s mz mj r2)                              
foldRec i s mz mj (Mezcla r1 r2)       = mz  (foldRec i s mz mj r1) (foldRec i s mz mj r2)                  
foldRec i s mz mj (Montaje r1 r2 r3)   = mj  (foldRec i s mz mj r1) (foldRec i s mz mj r2) (foldRec i s mz mj r3)  

recRec :: (Nombre -> Gramos -> [Sabor] -> b) -> 
            (([Sabor] -> Bool) -> Receta -> b -> Receta -> b -> b) -> 
                (Receta -> b -> Receta -> b -> b) -> 
                    (Receta -> b -> Receta -> b -> Receta -> b -> b) -> Receta -> b
recRec i s mz mj (Ingrediente n g ss) = i n g ss                                            
recRec i s mz mj (Sustituto f r1 r2)  = s f r1 (recRec i s mz mj r1) r2 (recRec i s mz mj r2)                              
recRec i s mz mj (Mezcla r1 r2)       = mz  r1 (recRec i s mz mj r1) r2 (recRec i s mz mj r2)                  
recRec i s mz mj (Montaje r1 r2 r3)   = mj  r1 (recRec i s mz mj r1) r2 (recRec i s mz mj r2) r3 (recRec i s mz mj r3)  

-- ej4
pesoTotal = recRec  (\_ g _ -> g)
                    (\f r1 rs1 r2 rs2 -> if f (saboresDe r1)
                                            then rs1
                                            else rs2)
                    (\_ rs1 _ rs2 -> rs1 + rs2)
                    (\_ rs1 _ rs2 _ rs3 -> rs1 + rs2 + rs3)

escalarPorciones = flip (foldRec    (\n g ss k -> Ingrediente n (g * k) ss)
                                    (const Sustituto)
                                    (const Mezcla)
                                    (const Montaje))


ingredientesDelNivel = flip (foldRec    (\n g ss l -> esCeroEn l ss)
                                    (\f rs1 rs2 l -> esCeroEn l (rs1 (l-1)) ++ esCeroEn l (rs1 (l-1)))
                                    (\rs1 rs2 l -> esCeroEn l (rs1 (l-1)) ++ esCeroEn l (rs2 (l-1)))
                                    (\rs1 rs2 rs3 l -> esCeroEn l (rs1 (l-1)) ++ esCeroEn l (rs2 (l-1)) ++ esCeroEn l (rs3 (l-1))))

preMezclar = foldRec Ingrediente Sustituto mezclar Montaje
resolverSustitutos = foldRec Ingrediente (\f rs1 rs2 -> if f (saboresDe rs1) then rs1 else rs2) Mezcla Montaje

-- ej5
-- a
listaDeCompras :: Receta -> [(Nombre, Gramos)]
listaDeCompras = foldRec (\n g ss -> [(n, g)])
                         (\f rs1 rs2 -> mr rs1 rs2)
                         mr
                         (\rs1 rs2 rs3 -> mr rs1 (mr rs2 rs3))

mr :: [(Nombre, Gramos)] -> [(Nombre, Gramos)] -> [(Nombre, Gramos)]
mr xs ys = foldr ys (\x rs -> case lookup (fst x) ys
                                    Just v -> sumarGramos x rs
                                    Nothing -> sortBy (\(n, _) (n', _) -> compare n n') (x : rs))

sumarGramos :: (Nombre, Gramos) -> [(Nombre, Gramos)] -> [(Nombre, Gramos)]
sumarGramos (n, g) xs = foldr [(n, g)] (\(n', g') rs -> if n == n'
                                                            then (n', g' + g) : rs
                                                            then (n', g') : rs)
-- b
alcanzaLaDespensa :: [(Nombre, Gramos)] -> Receta -> Bool
alcanzaLaDespensa = flip (foldRec (\n g ss xs -> case lookup n xs
                                                    Just v ->  g >= v -- ej tengo 10 de azucar. La lista de compras pide 15 de azucar. La pregutna es: YO tengo mas o la misma cantidad que pide la lista de compras? En este caso NO lo tengo, porque 10 < 15. En el parcial me lo marcaron como que esta al reves. Para mi no lo esta. g = lo que tengo, v = lo que deberia de tener
                                                    Nothing -> False)
                                    (\f rs1 rs2 xs -> rs1 && rs2)
                                    (\rs1 rs2 xs -> rs1 && rs2)
                                    (\rs1 rs2 rs3 xs -> rs1 && rs2 && rs3))
                        

