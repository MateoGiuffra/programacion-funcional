# Correcciones del profe y nota

Tinta roja = profe. Tinta azul = usuario.

## Nota / grilla (foto 01, hoja 1/5)

- Arriba a la derecha, en rojo: "(D) (desaprobado)" [?]. La "D" va encerrada en un circulo.
- Grilla roja dibujada sobre el encabezado de la hoja, con tres filas y una columna final:
  - Fila 1: numeros de ejercicio, 5 bloques (se leen "1", "2", "3", "4", "5").
  - Fila 2: sub-items (letras a, b, c, d...) [?] por bloque; la primera celda a la izquierda es una etiqueta (parece "c" [?]).
  - Fila 3: valoracion por sub-item; etiqueta a la izquierda "B" [?] y valores "B", "R" (y "R-"):
    - Ej 1 (4 celdas): B, R, B, R [?]
    - Ej 2 (3 celdas): R, B, R [?] (la tercera celda parece "R-")
    - Ej 3 (5-6 celdas): B, B, B, B, B [?], mas una celda con un guion/blanco
    - Ej 4 (4 celdas): R-, R-, B, R- [?]
    - Ej 5 (1-2 celdas): R-, R- [?]
  - Columna final (valoracion global): arriba "b" [?], abajo "R-".
- No hay un puntaje numerico visible. Las letras B/R/R- se interpretan como Bien/Regular/Regular menos [?]; esta interpretacion es del transcriptor.

## Marcas por ejercicio

### Ejercicio 1a, pesoTotal (foto 01)
- Tilde roja a la derecha del final de `pesoTotal (Montaje r1 r2 r3) = ... + pesoTotal r3` (junto a la linea `+ pesoTotal r3`). Sin comentario.

### Ejercicio 1b, escalarPorciones (fotos 01, 02)
- Sin marcas visibles.

### Ejercicio 1e, resolverSustituidos / reemSust (foto 05)
- Subrayado rojo bajo `(saboresDe r1)` y circulo rojo alrededor de `r1` en `reemSust f r1 r2 = if f (saboresDe r1)`.
- Comentario rojo a la derecha: "Calculo sobreDe para r1 rec" [?] (es decir: calcula saboresDe sobre r1 sin resolver sustituidos recursivamente).

### preMezclar (foto 05)
- Sin marcas rojas claras. Marca en `mezclar r1 r2 = Mezcla r1 r2`: un tachon sobre la ultima palabra de la linea (tinta roja o negra [?]).

### ingredientesDelNivel IDN (foto 06)
- "?" rojo sobre la primera ecuacion (Ingrediente).
- Comentario rojo arriba a la derecha: "Incompleto, es contradictorio esCeroE" [?] (lectura aproximada; palabras 1 y 3 inciertas).

### Ejercicio 2, demostracion (fotos 02, 03, 04)
- Foto 02, junto al "2)": marca roja (punto grueso) y texto "Pro tabn." [?].
- Foto 02, a la izquierda de la linea `¿ pesoTotal (escalarPorciones n r) = (*n) (pesoTotal r) ?`: texto rojo "Sep..." [?].
- Foto 03, caso CI3: "TI ?" en rojo debajo de HI3 (falta desarrollar la tesis inductiva TI; el "¿" del usuario queda solo).
- Foto 03, caso CB, LD, junto a la justificacion `(*)`: comentario rojo "Falta conmut" [?] (probable: falta conmutatividad al pasar de `(*n) g` a `n * g`).
- Foto 03, caso CI1 LI, sobre la justificacion "pesoTotal.2": "No" en rojo.
- Foto 04, caso CI1 LD, sobre la justificacion "pesoTotal.2": subrayado rojo bajo "pesoTotal.2".
- Foto 04, caso CI2 LD: subrayado rojo bajo "arit" y comentario rojo "Atrimu Suc de or" [?] (ilegible; podria referir a la propiedad aritmetica/distributiva usada).
- Marcas rojas en el borde izquierdo de las fotos 03 y 04 (restos de la grilla de la foto 01 vistos en el lado de la hoja).

### Ejercicio 3, foldRec / recRec (fotos 06, 07)
- Sin marcas sobre las definiciones de foldRec/recRec.

### Ejercicio 4, esquemas (fotos 07, 08)
- Foto 07, `pesoTotal = recRec ...`: tilde roja a la izquierda de la primera lambda `(\f r1 rs1 r2 rs2 -> if f (saboresDe r1) then rs1 else rs2)`.
- Foto 07, `escalarPorciones = flip (foldRec ...`: subrayado rojo bajo `flip`, "MAL" en rojo debajo; subrayados rojos bajo `Sustituto`, `Mezcla` y `Montaje`; a la derecha "No tipan con flip" [?] (probable: los constructores no tipan con flip).
- Foto 08, `IDN = flip (recRec ...`: "¿ Por que no foldRec ?" [?] escrito en rojo sobre la linea, mas subrayado rojo bajo `recRec`.
- Foto 08, `rS = foldRec Ingrediente reemSust Mezclar Montaje`: comentario rojo "Arrastra error" debajo, con subrayado rojo bajo `Ingrediente`.

### Ejercicio 5, alcanzaLaDespensa (foto 08)
- Subrayado rojo bajo `g >= v`; a la derecha "Al reves" en rojo.
- Debajo de todo, en rojo: "No usa listaDeCompras" [?] con una marca vertical roja a la izquierda (garabato/signo tipo "!").

### Ejercicio 5, listaDeCompras (foto 09)
- Subrayado rojo bajo `rs` en `mr = foldr (\(n,g) rs xs -> ...`, con "No se usa" en rojo [?].
- Subrayado rojo bajo `[]` (final de `mr`), con "No tipa" en rojo.
- Circulo rojo alrededor de `(:)` en `Just v -> map (:) (\(n',g') -> ...`; "?" rojo a la izquierda de la linea `if n == n'`.
- Subrayado rojo bajo `n < n2` en `addInOrder`, con flecha roja hacia abajo y el texto "Tiene que ser un Ordering, no Bool".
- En el margen derecho, marcas rojas verticales (restos de la grilla / reglas) sin comentario.

## Nota final

- Visible: "(D) (desaprobado)" en rojo en la hoja 1/5 [?]. No figura un numero.
