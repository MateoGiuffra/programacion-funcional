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

-- a
duracion :: Fiesta -> Minutos
duracion (Tema n g m)  = m
duracion (Brindis m)   = m                        
duracion (Bis fg f)     = if fg (generos f)
                            then duracion f + duracion f
                            else duracion f
duracion (Tanda f1 f2) = duracion f1 + duracion f2   

-- b
temasQueSuenan :: Fiesta -> [Titulo]
temasQueSuenan (Tema n g m)  = [n]
temasQueSuenan (Brindis m)   = []
temasQueSuenan (Bis fg f)    = if fg (generos f)
                                    then temasQueSuenan f ++ temasQueSuenan f
                                    else temasQueSuenan f
temasQueSuenan (Tanda f1 f2) = temasQueSuenan f1 ++ temasQueSuenan f2

-- c
remixar :: (Titulo -> Titulo) -> Fiesta -> Fiesta
remixar ft (Tema n g m)  = Tema (ft n) g m
remixar ft (Brindis m)   = Brindis m
remixar ft (Bis fg f)    = Bis fg (remixar ft f)
remixar ft (Tanda f1 f2) = Tanda (remixar ft f1) (remixar ft f2)

-- d
primerTemaDe :: Genero -> Fiesta -> Maybe Titulo
primerTemaDe gr (Tema n g m)  = if gr == g
                                    then Just n
                                    else Nothing
primerTemaDe gr (Brindis m)   = Nothing
primerTemaDe gr (Bis fg f)    = primerTemaDe gr f
primerTemaDe gr (Tanda f1 f2) = case primerTemaDe gr f1 of
                                    Nothing -> primerTemaDe gr f2
                                    mt -> mt
-- e
grabar :: Fiesta -> Fiesta
grabar (Tema n g m)  = Tema n g m
grabar (Brindis m)   = Brindis m                        
grabar (Bis fg f)    = if fg (generos f)
                            then Tanda (grabar f) (grabar f)
                            else grabar f
grabar (Tanda f1 f2) = Tanda (grabar f1) (grabar f2)

-- ej 3 esquemas

foldFiesta :: (Titulo -> Genero -> Minutos -> b) -> (Minutos -> b) -> (([Genero] -> Bool) -> b -> b) -> (b -> b -> b) -> Fiesta -> b
foldFiesta tm br bi td (Tema n g m)  = tm n g m
foldFiesta tm br bi td (Brindis m)   = br m                        
foldFiesta tm br bi td (Bis fg f)    = bi fg (foldFiesta tm br bi td f)
foldFiesta tm br bi td (Tanda f1 f2) = td (foldFiesta tm br bi td f1) (foldFiesta tm br bi td f2)

recFiesta  :: (Titulo -> Genero -> Minutos -> b) -> (Minutos -> b) -> (([Genero] -> Bool) -> Fiesta -> b -> b) -> (Fiesta -> b -> Fiesta -> b -> b) -> Fiesta -> b
recFiesta  tm br bi td (Tema n g m)  = tm n g m
recFiesta  tm br bi td (Brindis m)   = br m                        
recFiesta  tm br bi td (Bis fg f)    = bi fg f (recFiesta  tm br bi td f)
recFiesta  tm br bi td (Tanda f1 f2) = td f1 (recFiesta  tm br bi td f1) f2 (recFiesta  tm br bi td f2)

-- ej 4
duracion' = recFiesta (\n g m -> m) id (\fg f rs ->  if fg (generos f) (\f1 rs1 f2 rs2 -> rs1 + rs2)
                                                        then rs * 2
                                                        else rs)

temasQueSuenan' = recFiesta (\n g m -> [n])
                            (const [])
                            (\fg f rs ->  if fg (generos f) 
                                            then rs ++ rs
                                            else rs)
                            (\f1 rs1 f2 rs2 -> rs1 ++ rs2)

remixar' = flip (foldRec (\n g m ft -> Tema (ft n g m))
                        (\m ft -> Brindis m)
                        (\fg rs ft -> Bis fg (rs ft))
                        (\rs1 rs2 ft -> Tanda (rs1 ft) (rs2 ft)))

primerTemaDe' = flip (foldRec (\n g m gr -> if gr == g then Just n else Nothing)
                        (\m gr -> Nothing)
                        (\fg rs gr -> rs gr)
                        (\rs1 rs2 gr -> case rs1 gr of
                                            Nothing -> rs2 gr
                                            mt      -> mt ))

grabar' = recFiesta Tema
                    Brindis
                    (\fg f rs ->  if fg (generos f) 
                                    then Tanda rs ++ rs
                                    else rs)
                    (\f1 rs1 f2 rs2 -> Tanda rs1 rs2)

-- ej 5
vecesQueSuena :: Fiesta -> [(Titulo, Int)]
vecesQueSuena = vQS . (recFiesta  (\n g m -> [(n, 1)])
                                  (const [])  
                                  (\fg f rs -> if fg (generos f)
                                                then rs ++ rs
                                                else rs)
                                  (\f1 rs1 f2 rs2 -> rs1 ++ rs2))

vQS :: [(Titulo, Int)] -> [(Titulo, Int)]
vQS xs = let ordAlf = sortBy (\(n1,_) (n2,_) -> compare n n2) xs
             group  = groupBy (\(n1,_) (n2,_) -> n == n2) ordAlf in
                sumYComprimirL group

sumYComprimirL :: [[(Titulo, Int)]] -> [(Titulo, Int)]
sumYComprimirL = foldr (\xs rs -> (comprimir xs) : rs) []

comprimir :: [(Titulo, Int)] -> (Titulo, Int)
comprimir = foldr1 (\(n, i) rs -> let (n', i') = rs in (n', i' + i))

temaDeLaNoche :: Fiesta -> Maybe Titulo
temaDeLaNoche f = let me = masEscuchado (vecesQueSuena f) in
                        if null me then Nothing else Just (fst me)

masEscuchado :: [(Titulo, Int)] -> (Titulo, Int)
masEscuchado = foldr1 (\(n, g) rs -> if g > snd rs
                                        then (n, g)
                                        else masEscuchado rs)