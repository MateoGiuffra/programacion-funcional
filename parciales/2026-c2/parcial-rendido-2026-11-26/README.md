# Parcial rendido 2026-11-26 (Programacion Funcional, UNQ)

- Cuatrimestre: 2026-c2. Tipo: parcial/recuperatorio no figura en las fotos [?].
- Dominio: recetas (`Ingrediente`, `Sustituto`, `Mezcla`, `Montaje`), con ejercicios de recursion explicita, demostracion por induccion estructural, esquemas (`foldRec`, `recRec`) y listas.
- Fecha escrita en la hoja: 19/11/2026 (las fotos son del 26/11).
- Enunciado: NO esta en las fotos (ver `01-enunciado.md`).
- Nota final: "(D) (desaprobado)" en rojo [?]. No hay puntaje numerico; hay una grilla roja con B / R / R- por sub-item (ver `03-correcciones-y-nota.md`).
- Puntaje por ejercicio (lectura de la grilla [?]): Ej1 B R B R; Ej2 R B R; Ej3 B B B B B; Ej4 R- R- B R-; Ej5 R- R-.
- `06-criterio-de-correccion.md`: qué letra dejó cada error en tres parciales corregidos (inferido).

## Lo que se ve en las fotos

Bien (tildes / sin marca):
- `pesoTotal` por recursion explicita: tilde del profe.
- `pesoTotal` con `recRec`: tilde del profe.
- `escalarPorciones` explicita y casos CB, CI1 y CI2 de la demo desarrollados sin tachones del profe sobre la estructura general (con observaciones puntuales).

Errores marcados por el profe:
- Demo: falta conmutatividad en CB (`Falto Conmut`), "No" y subrayados sobre las justificaciones `pesoTotal.2`/`arit`, falta el caso CI3 (queda "TI ?").
- `escalarPorciones` con `flip (foldRec ...)`: "MAL", "No tipan con flip".
- `alcanzaLaDespensa`: comparacion `g >= v` "Al reves"; "No usa listaDeCompras".
- `listaDeCompras`: `mr` con `foldr` ("No tipa", "No se usa"), `addInOrder` con `n < n2` en `sortBy` debe devolver un `Ordering`, no `Bool`.
- `reemSust`/`rS`: calculo de `saboresDe` para r1 sin recursion; `rS` con foldRec "Arrastra error".

## Orden de fotos

1. `01-hoja1-front-ej1ab-grilla-nota.jpeg` hoja 1/5, grilla y nota, ej 1a, 1b
2. `02-hoja1-back-ej1b-ej2-demo-inicio.jpeg` escalarPorciones Montaje, inicio de la demo (2)
3. `03-hoja2-front-ej2-demo-casos.jpeg` hoja 2/5
4. `04-hoja2-back-ej2-demo-fin.jpeg` hoja "3/5" (el usuario escribe 3/5), fin de la demo
5. `05-hoja3-ej1e-resolverSustituidos-premezclar.jpeg` hoja 3/5, rS/reemSust, pM/mezclar
6. `06-hoja3-back-ej1-ingredientesDelNivel-ej3-foldRec.jpeg` IDN, foldRec
7. `07-hoja4-ej3-recRec-ej4-pesoTotal-escalarPorciones.jpeg` hoja 4/5, recRec, ej 4
8. `08-hoja4-back-ej4-ingredientesDelNivel-alcanzaLaDespensa.jpeg` IDN, pM, rS, alcanzaLaDespensa
9. `09-hoja5-listaDeCompras.jpeg` hoja 5/5, listaDeCompras

## Dudas de transcripcion

- 01-hoja1-front: grilla roja completa (columnas, letras de sub-items y valores B/R/R-); "(D) (desaprobado)"; tachado en `pesoTotal (Mezcla ...)`.
- 02-hoja1-back: "Pro tabn.", "Sep..." (rojo).
- 03-hoja2-front: "Falto Conmut"; justificaciones `.1/.2`; "No" sobre `pesoTotal.2`.
- 04-hoja2-back: "(*) / aritm." tachado; "Atrimu Suc de or" (rojo); `pesoTotal.3`.
- 05-hoja3-ej1e: "Calculo sobreDe para r1 rec"; tachon en `mezclar r1 r2 = Mezcla r1 r2`; `Mezcla`/`premezclar` tachado.
- 06-hoja3-back-ej1: comentario rojo arriba a la derecha ("Incompleto, es contradictorio esCeroE"); detalles de `IDN`; tipo de `foldRec` parcialmente cubierto por corrector; `mz`/`mj`.
- 07-hoja4-ej3-ej4: tipo de `recRec`; lambda de `escalarPorciones` ("\nog sn"); "No tipan con flip".
- 08-hoja4-back: "¿Por que no foldRec?" (rojo arriba); lambdas de `IDN` y `alcanzaLaDespensa` parcialmente cubiertos por corrector; "No usa listaDeCompras"; `Mezclar` mayuscula.
- 09-hoja5: `rs` en `mr`; "No se usa"; `g + v`; linea tachada ilegible sobre `mr ::`.
- Enunciado: ausente en las 9 fotos; los tipos listados en `01-enunciado.md` son reconstruidos [?].
