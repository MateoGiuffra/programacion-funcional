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
minutoDeInicio :: Titulo -> Fiesta -> Maybe Minutos
minutoDeInicio t f = mDI t (Nothing, 0) f

               -- minuto de inicio
                              -- suma de minutos
mDI :: Titulo -> (Maybe Minutos, Minutos) -> Fiesta -> (Maybe Minutos, Minutos)
mDI t (mA, ms) (Tema n g m)  = if t == n
                                then (Just ms, ms)
                                else (Nothing, ms ++ m)
mDI t (mA, ms) (Brindis m)   = (Nothing, ms + m)
mDI t (mA, ms) (Bis fg f)    = if fg (generos f)
                                then let (mA', ms') = mDI t (mA, ms) f in
                                        (combineM (+) mA mA', ms + ms')
                                else mDI t (mA, ms) f
mDI t (mA, ms) (Tanda f1 f2) = case mDI t (mA, ms) f1 of
                                    (Nothing, ms') -> mDI t (mA, ms + ms') f2
                                    a -> a


combineM :: (a -> b -> c) -> Maybe a -> Maybe b -> Maybe c
combineM f (Just x) (Just y) = Just (f x y)
combineM _ _        _        = Nothing
-- combineM (+) (Just 1) (Just 2) = Just 3
-- combineM (+) (Just 1) Nothing  = Nothing

