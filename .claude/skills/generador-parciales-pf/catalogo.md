# Catálogo: usados, tonos y cómo inventar

## Parciales reales (no reciclar su ADT con otro nombre)

| Parcial | ADT (resumen) | Función adentro | Demo |
|---|---|---|---|
| Incidente en el Núcleo (2026-c1) | `Terminal \| Servidor Potencia R \| Firewall (Ataque->Bool) R \| Switch (Ataque->Dir) R R` | bloquea / ordena, sobre el acumulador | `intensidadRestante i . combinarFirewalls = intensidadRestante i` |
| Recetas (2026-c2) | `Ingrediente \| Sustituto ([Sabor]->Bool) R R \| Mezcla \| Montaje` | elige, sobre `saboresDe` | `pesoTotal . escalarPorciones n = (*n) . pesoTotal` |
| Acueductos (recu 2026-c1) | `Vertiente \| Filtro (Caudal->Bool) A \| Confluencia \| Divergencia` | anula, sobre el caudal | `maximoCaudal . comprimirAcueducto = maximoCaudal` |
| Calabozos (recu 2c2025) | `Salida \| Celda r \| Pasillo Int C \| Bifurcacion C g C` | — (dos parámetros de tipo) | `cantCeldas . appDup (liberarMuchos . mapa) = const 0` |
| Tipado simple (S2 2025) | `Exp` con operaciones como funciones, `Cmd`, `State` | operaciones | `typecheck = tvalue . flip evalExp env` |
| Animaciones | `Espera \| Mov \| Sec \| Par` | — | `duracion . alargar k = (k*) . duracion` |
| MultiSet (2021s2) | `EmptyMS \| AddMS \| RemoveMS \| UnionMS \| MapMS (a->a)` | transforma | `evalMSE . simpMSE = evalMSE` |
| Nim (2023s1), ThreeT (2018s1), PrefixT, Spaceship, Tortuga (2021s1) | lista con montones, ternarios, binario con datos, DSL con `:#:` | — | roundtrip, `size` contra `sum . map`, `map` |

## Generados (no repetir forma, dominio ni tono de los últimos 3)

| N° | Dominio | Nivel | Forma | Función adentro | Tono | Demo |
|---|---|---|---|---|---|---|
| 001 | torneo | facil | binario con base vacía | — | neutro | — |
| 002 | facturación | medio | binario + unario con factor | — | neutro | — |
| 003 | mensajería | parcial (formato viejo) | 2 base, 2 unarios, binario | `Edicion (String->String)` transforma | neutro | — |
| 004 | demo del `if` | práctica de demo | lista | — | — | — |
| 005 | mudanza | dificil | unario con rótulo, unario con predicado, binario ordenado | `Fragil (Kilos->Bool)` sobre el peso de lo que va **encima** (viene del hermano) | crónica familiar, primera persona, humor | `para todo e. rotos e . encajonar r = rotos e` (HI generalizada, 2 lemas) |
| 006 | fiesta de 15 | parcial | 2 base, unario con predicado, binario | `Bis ([Genero]->Bool)` repite, sobre `generos` | instrucciones del DJ, coloquial | `temasQueSuenan . remixar f = map f . temasQueSuenan` |
| 007 | circuitos de lámparas | parcial | polimórfico `Circuito a`, 2 binarios de semántica opuesta | — | instructivo de kit escolar, seco y numerado | `conduce . simplificar = conduce` (lema por auxiliar, por casos) |

Los generados de `parciales/generados/ia/` son forks de reales: no cuentan como dominios nuevos.

## Tonos (registro de la descripción)

Usados: crónica de ciencia ficción (Incidente), restaurante en un barco (Recetas), técnico seco (Acueductos, Calabozos, Tipado, 007), juego (Animaciones), crónica familiar en primera persona (005), instrucciones coloquiales de un DJ (006).

Disponibles: reglamento burocrático de un ministerio absurdo · bitácora de expedición · cuento infantil · acta de un consorcio de vecinos · relato policial · folleto turístico · manual de un videojuego retro · relato de radio deportiva · carta de una abuela · informe de laboratorio · leyenda de pueblo · guion de un programa de cocina.

## Dominios disponibles

Riego por turnos, subte con combinaciones, cadena de suministro, colonia espacial, permisos de un edificio, protocolo de mensajes con reintentos, árbol genealógico, delivery con escalas, cadena alimenticia, testamento con legados y mitades, planilla de cálculo con fórmulas, editor de texto con deshacer, cinta de montaje de una fábrica, cultivos por estación, biblioteca con préstamos, mazo con reglas, semáforos de una ciudad, mochila de un juego de rol, expediente que pasa por oficinas, observatorio con turnos de telescopio.

## Qué puede hacer la función de un constructor (variar)

| Efecto | Visto en | Lectura típica |
|---|---|---|
| Bloquear todo | Incidente (`Firewall`) | `Maybe` en la semántica |
| Elegir una de dos | Recetas (`Sustituto`) | `if` en la semántica |
| Anular la parte | Acueductos (`Filtro`) | valor neutro (0, `[]`) |
| Decidir el orden | Incidente (`Switch`) | el acumulador pasa de una rama a la otra |
| Repetir | 006 (`Bis`) | duplica el aporte |
| Dañar lo de adentro según el contexto | 005 (`Fragil`) | el contexto viene del hermano |
| Transformar el valor | MultiSet (`MapMS`), 003 (`Edicion`) | `map` en la semántica |
| Sin usar todavía | — | decidir cuántas veces, decidir hasta dónde se recorre, desempatar, renombrar según una regla |

Y qué mira: un acumulador que viene de afuera, una observación dada en la base (`saboresDe`, `generos`), el resultado de la subestructura, o algo que viene de un hermano.

## Mecánica para inventar (en este orden)

1. **Semántica:** qué significa un valor (un número, una lista, un `Maybe`, un estado que se hila).
2. **Constructor con función:** qué mira y qué efecto tiene (tabla de arriba). Si mira una observación, darla en la base.
3. **Resto de constructores:** 3 o 4 en total, cada uno con un rol propio (base con dato, unario que anota o modifica, binario en serie o en paralelo, bifurcación con dato). Aplicar la prueba de relleno de SKILL.md.
4. **Propiedad y lema**, antes de seguir: una transformación que preserve lo que lee la función del constructor (lema por inducción), o que use un auxiliar por casos (lema por casos). En `dificil`, que la semántica tenga un parámetro que cambia.
5. **Funciones del ej. 1:** de tipos distintos (anatomia.md, sección 6), incluida la transformación de la propiedad y una trampa de original contra procesado.
6. **Ejemplos:** 2 a 4 valores con nombre que activen cada regla; al menos uno que haga caer la trampa.

## Ejemplos de propiedades por nivel

- facil: `size = length . toList`; `length (toList (mapT f t)) = length (toList t)`.
- medio: `toList (mapT f t) = map f (toList t)`; `eval . simp = eval` con una sola regla.
- parcial: `sem . trans = sem` con un lema por inducción sobre la observación dada; `obs . trans f = map f . obs` con lema y `if`.
- dificil: semántica con acumulador que cambia (HI generalizada) más un lema; `eval . simp = eval` con un auxiliar por casos.
