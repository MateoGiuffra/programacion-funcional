# 02 - Demostraciones (Programación Funcional, UNQ)

## Resumen: demo en 7 líneas

1. **`PROP:` y `DEM:`**, y recién ahí **extensionalidad:** `f = g` pasa a `para todo xs. f xs = g xs`.
2. **Desarmá `(.)`** (y `flip`, etc.) en ambos lados, con su frase.
3. **`Sea ...`** para cada variable e **inducción** sobre la de tipo recursivo (la que apareció en 1).
4. **Planteá TODOS los casos** sin desarrollar: `casoBase)`, `casoInductivo)` con `HI)` y `TI)`.
5. **Desarrollá** cada caso con `LI)` y `LD)`, una ecuación por paso y su justificación.
6. **HI en el paso clave:** si un inductivo cierra sin usarla, algo falla.
7. **Cierre:** `Vale para este caso.` en cada uno y `La propiedad vale.` al final.

## Estructura de una demostración

Tres columnas: `=`, el paso, la justificación.

### Los 7 pasos (frases en el acordeón de abajo)

1. **Declarar la propiedad:** `PROP: ¿ ... ?` (con sus `para todo`) y abajo `DEM:`.
2. **Extensionalidad**, y ahí aparece la variable sobre la que inducís. Paréntesis en **ambos** lados: `(f . g) x = (h . f) x`.
3. **Desarmar** `(.)`, `flip`, etc., uno por cada operador aplicado, en ambos lados.
4. **Presentar las variables** (`Sea r :: Receta, n :: Int`) y **anunciar** el tipo de demo: inducción estructural (sobre un tipo de dato) o análisis de casos (sobre valores, p. ej. si `m1` es `Eliminado` o no).
5. **Plantear TODOS los casos** sin desarrollar, con `HI)` y `TI)` en los inductivos.
6. **Desarrollar** cada caso con `LI)` y `LD)`; justificación `<funcion>.<n>`, `HI` o nombre de lema.
7. **Cerrar** cada caso y la demo.

**Variables y "¿sobre qué inducís?":** en `(map f . map g) = map (f . g)` hay tres cosas: `f`, `g` y la lista. `f` y `g` no se tocan en toda la demo. La que aparece **al aplicar extensionalidad** (`xs`) es la del tipo recursivo: sobre esa abrís casos. Las tres se presentan juntas en el `Sea` del paso 4.

**Ojo, parámetro que cambia en la recursión** (ej. `intensidadRestante (i + p) r`): no pongas `Sea i`. Si fijás `i`, la HI solo habla de ese `i` y no la podés usar con `i + p`. Poné `Sea r :: Red.` y dejá `para todo i.` en la HI y en la TI; dentro de cada caso, `Sea i :: Ataque.`

**Orden de los `para todo`:** primero los parámetros que ya venían en la propiedad y adentro la variable que agrega extensionalidad: `para todo n. para todo r.`

- Un `HI)` si hay un campo recursivo; `HI1)` / `HI2)` si hay dos.
- Análisis de casos: cada planteo lleva su condición en vez de un constructor (`c1) n = 0`, `c2) n /= 0`).
- Para "todo lo demás": disyunción de negaciones (`ó`), **nunca** conjunción.

### Ejemplo completo: `long . dup = (2 *) . long`

```haskell
data Lista = Vacia | Cons Int Lista

long :: Lista -> Int
long Vacia      = 0              -- long.1
long (Cons x r) = 1 + long r     -- long.2

dup :: Lista -> Lista
dup Vacia      = Vacia                    -- dup.1
dup (Cons x r) = Cons x (Cons x (dup r)) -- dup.2
```

```
PROP: ¿ long . dup = (2 *) . long ?
DEM:
Por principio de extensionalidad, es equivalente decir
    ¿ para todo l. (long . dup) l = ((2 *) . long) l ?
por def. de (.), en ambos lados, es equivalente decir
    ¿ para todo l. long (dup l) = (2 *) (long l) ?
Sea l :: Lista.
por principio de induccion estructural, sobre la estructura de l

casoBase) l = Vacia
    ¿ long (dup Vacia) = (2 *) (long Vacia) ?

casoInductivo) l = Cons x r
    HI) ¡ long (dup r) = (2 *) (long r) !
    TI) ¿ long (dup (Cons x r)) = (2 *) (long (Cons x r)) ?

casoBase)
    LI) long (dup Vacia)
      = long Vacia          -- dup.1
      = 0                   -- long.1
    LD) (2 *) (long Vacia)
      = (2 *) 0             -- long.1
      = 2 * 0               -- sección de operadores
      = 0                   -- aritm.
    Vale para este caso.

casoInductivo)
    LI) long (dup (Cons x r))
      = long (Cons x (Cons x (dup r)))   -- dup.2
      = 1 + long (Cons x (dup r))        -- long.2
      = 1 + (1 + long (dup r))           -- long.2
      = 1 + (1 + (2 *) (long r))         -- HI
      = 1 + (1 + 2 * long r)             -- sección de operadores
    LD) (2 *) (long (Cons x r))
      = (2 *) (1 + long r)               -- long.2
      = 2 * (1 + long r)                 -- sección de operadores
      = 2 * 1 + 2 * long r               -- distributiva
      = 2 + 2 * long r                   -- aritm.
      = (1 + 1) + 2 * long r             -- aritm.
      = 1 + (1 + 2 * long r)             -- asociatividad de (+)
    Vale para este caso.

La propiedad vale.
```

- `(*n) g = g * n` es **sección de operadores**, no beta reducción. Para pasar a `n * g` falta otro paso: **conmutatividad**.
- Cuando reordenes o repartas, nombrá la propiedad (conmutatividad, asociatividad, distributiva). `aritm.` solo para hacer cuentas.

### Frases (acordeón de consulta)

| Situación | Frase exacta |
| :---- | :---- |
| Declarar la propiedad | `PROP: ¿ para todo <params>. <propiedad> ?` y abajo `DEM:` |
| Extensionalidad | `Por principio de extensionalidad, es equivalente decir` + `¿ para todo <params>. para todo <var>. (<izq>) <var> = (<der>) <var> ?` |
| Desarmar `(.)` | `por def. de (.), en ambos lados, es equivalente decir` |
| Presentar variables | `Sea <var> :: <Tipo>, <param> :: <Tipo>.` |
| Desarmar `flip` | `por def. de flip, es equivalente decir:` (o como justificación: `flip`) |
| Inducción | `por principio de induccion estructural, sobre la estructura de <var>` |
| Análisis de casos | `por analisis de casos sobre <var1>, <var2>, ...` |
| Caso base / inductivo | `casoBase<N>) siendo <parámetros> cualquiera. <var> = <Constructor>` (igual con `casoInductivo<N>)`) |
| Hipótesis / tesis | `HI<n>) ¡ <propiedad> !` / `TI) ¿ <propiedad> ?` |
| Objetivo de un caso base | `¿ <propiedad> ?` (sin HI) |
| Lados | `LI)` / `LD)` |
| Justificar | `<funcion>.<n>` (ecuación, desde 1) · `HI` / `HI1 y HI2` · `<nombreDelLema>` |
| Cerrar caso / demo | `Vale para este caso.` (o `Para este caso vale.`) / `La propiedad vale.` |
| Sub-caso | `c<N>) siendo <parámetros> cualquiera. <var> = <forma concreta>` |
| "Todo lo demás" | `c<N>) <cond 1> ó <cond 2>` — **nunca "y"** |

### Usar la HI (o un lema)

- **Sustituí la expresión entera**, sin wrapper de más.
- **Alarma:** un caso inductivo que cierra sin HI está mal (falta abrir un caso o se asume algo).
- **Si hay más de una HI** (`HI1`, `HI2`), lo normal es usar **ambas en el mismo caso**, a veces en el mismo paso (`-- HI1 y HI2`). Ej.: `evalMSE (UnionMS e1 e2)` → `evalMSE (simpMSE e1) ++ evalMSE (simpMSE e2) = evalMSE e1 ++ evalMSE e2` (`PF_2021s2_P1-MultiSetLanguage`, caso `UnionMS`).
- Usá el nombre real de la variable del contexto, no el de otra definición.
- **Lemas:** sacan una sub-demo repetida. **Necesitan su propia demo**; si su función no es recursiva alcanza con abrir casos.
- **Un lema (afirmación general) NO usa la HI de la demo padre.** El lema vale para *cualquier* valor (`sean f y e cualesquiera`), y la HI solo habla de un subtérmino de ese caso: usarla sería suponer lo que todavía no probaste. Si el lema necesita inducción, tiene su **propia** HI. Si necesitás la HI para un paso, no es un lema: es un paso dentro del caso. Se ve en `LEMA-COMBINAR` (`incidente-en-el-nucleo.hs`: usa `combinar.2` y `intensidadRestante.3`, nada de la HI del padre) y en los lemas `evalMSE-simp*` del parcial de MultiSet.

### Demo por casos (no estructural)

Probar `leer (responder m1 m2) = leer m1 ++ leer m2` (`generados/003-mensajeria-parcial.hs:26-29`). Como no hay igualdad de funciones, no hace falta extensionalidad:

```haskell
responder Eliminado r = r              -- responder.1
responder o Eliminado = o              -- responder.2
responder o r         = Respuesta o r  -- responder.3
```

```
PROP: ¿ para todo m1. para todo m2. leer (responder m1 m2) = leer m1 ++ leer m2 ?
DEM:
Sean m1 :: Mensaje, m2 :: Mensaje.
por analisis de casos sobre m1, m2

c1) m1 = Eliminado
c2) m1 /= Eliminado, m2 = Eliminado
c3) m1 /= Eliminado, m2 /= Eliminado
```

- **Exhaustivos:** el complemento de "A y B" es "no A **o** no B". Con "y" quedan afuera los mixtos.
- **Sin valores concretos:** en c3 no escribas `m1 = Texto "a"` (probarías un ejemplo).
- **Comodín:** en c3 `responder.1` y `.2` no aplican, usás `responder.3` directo sin abrir `m1`.

### Demo con `if`

Si `f x = if <cond> then <e1> else <e2>`, la única forma de abrir el `if` es casar sobre `<cond>`. Es exhaustivo por construcción (`True` o `False`, no hace falta cuidar AND/OR):

```
por analisis de casos sobre <cond>

caso1) <cond> = True
LI)
    f x
=                 def. f, ya que <cond> = True (entra por la rama del then)
    <e1>
=                 <siguiente justificación>
    ...

caso2) <cond> = False
LI)
    f x
=                 def. f, ya que <cond> = False (entra por la rama del else)
    <e2>
=                 <siguiente justificación>
    ...
```

- Ej. real (`incidente-en-el-nucleo.hs:35`): `if f a then intensidadRestante a r else Nothing`, con `caso1) f a = True` y `caso2) f a = False`.
- **Atajo (`if` anidado donde el `else` de los dos niveles es la misma expresión `e2`):** en vez de abrir los 4 casos de `b1`, `b2`, podés citar directamente:

```haskell
if b1 then (if b2 then e1 else e2) else e2  =  if (b1 && b2) then e1 else e2
```

- Si los `else` **no** son la misma expresión, el atajo no aplica: abrí los casos combinados de `b1` / `b2` uno por uno.

**Dos formas de resolverla.** Ejemplo (`004-demo-if`), con la propiedad `cantidad (mayores y xs) + cantidad (noMayores y xs) = cantidad xs`, donde `mayores y (Cons x xs) = if x > y then Cons x (mayores y xs) else mayores y xs` (y `noMayores` con el `if` al revés). En el `casoInductivo`, después de `mayores.2` y `noMayores.2`, aparecen **dos `if` con la misma condición** `x > y`:

**Forma A: casos adentro del `casoInductivo`** (la más directa; el `if` aparece una sola vez)

```
por analisis de casos sobre x > y

c1) x > y = True
c2) x > y = False

c1)
    cantidad (if x > y then Cons x (mayores y xs') else mayores y xs') + cantidad (if x > y then noMayores y xs' else Cons x (noMayores y xs'))
=                       def. if, ya que x > y = True
    cantidad (Cons x (mayores y xs')) + cantidad (noMayores y xs')
=                       cantidad.2
    (1 + cantidad (mayores y xs')) + cantidad (noMayores y xs')
=                       aritm (asociatividad de +)
    1 + (cantidad (mayores y xs') + cantidad (noMayores y xs'))
=                       HI
    1 + cantidad xs'
c2)   (igual, con def. if ya que x > y = False; `cantidad.2` deja `a + (1 + b)` y
       `aritm` usa conmutatividad y asociatividad para llegar a `1 + (a + b)`)
```

**Forma B: lema** (saca los casos de la cadena principal; vale si se reutiliza o querés una cadena corta)

```
En la cadena principal, tras noMayores.2:
    cantidad (if x > y ...) + cantidad (if x > y ...)
=                       LEMA-BOOL
    1 + (cantidad (mayores y xs') + cantidad (noMayores y xs'))
=                       HI
    1 + cantidad xs'

LEMA-BOOL)
    ¿ para todo x, y, xs'.
        cantidad (if x > y then Cons x (mayores y xs') else mayores y xs')
      + cantidad (if x > y then noMayores y xs' else Cons x (noMayores y xs'))
      = 1 + (cantidad (mayores y xs') + cantidad (noMayores y xs')) ?
Sean x, y, xs' cualesquiera.
por analisis de casos sobre x > y   (c1 y c2, igual que en la Forma A, y cada una
termina en el lado derecho del lema)
```

- **Regla en ambas:** el lado derecho lleva paréntesis (`1 + (a + b)`) para que la HI quede **literal**.
- **Un lema (afirmación general) no usa la HI de la demo padre.** La HI se usa en la cadena principal, no adentro del lema.
- Ejemplo completo de la Forma B: `parciales/resolucion/mia/004-demo-if-con-lema.hs`.
