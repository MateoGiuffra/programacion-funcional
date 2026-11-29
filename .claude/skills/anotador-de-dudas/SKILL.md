---
name: anotador-de-dudas
description: Anotar dudas para consultar a los docentes por Discord, como mensajes listos para copiar, uno por pregunta y con su contexto (parcial o práctica, ejercicio, enunciado, definiciones). Usar cuando el usuario diga "anotá esta duda", "agregalo a dudas", "esto se lo pregunto al profe", "tengo una consulta para los docentes", "pasame las dudas para Discord", o cuando cuente qué le respondieron.
---

# anotador-de-dudas

Archivo: `dudas.md` en la raíz del repo. Leerlo antes de escribir.

## Cómo es la consulta en Discord
1. El usuario pide la consulta en un canal general: necesita un **Pedido** corto.
2. Después se abre un canal con los docentes: manda las preguntas **una por una**, eligiendo cuáles y en qué orden. Cada pregunta tiene que entenderse sola.

## Pasos
1. **Separar:** una duda por pregunta. Si el usuario junta varias en un mensaje, partirlas.
2. **Contexto, sin inventar:** buscar en el repo de dónde sale.
   - Parcial: cuál (tema, cuatrimestre) y qué ejercicio.
   - Práctica: número de práctica y ejercicio.
   - Si la pregunta necesita un enunciado o la definición de una función para entenderse, copiarlos del repo, solo las líneas necesarias.
   - Si no está en el repo o hay dudas, preguntarle al usuario.
3. **Escribir** cada duda en `dudas.md`, dentro de la tanda del día (`## Tanda N · <origen> (anotada AAAA-MM-DD)`):
   - `### N. <título corto> · \`pendiente\``
   - El mensaje, entre fences de **cuatro** backticks (````), para que los ``` de adentro se copien tal cual.
   - Debajo: `**Respuesta:** —`
4. **Pedido:** uno por tanda, al principio, con el mismo formato. Dice sobre qué es la consulta en 1-2 líneas.
5. **Verificar largo:** Discord corta en 2000 caracteres. Contar cada mensaje con un script; si se pasa, separar un mensaje `Contexto` y que la pregunta lo nombre.

## Formato del mensaje (Discord)
- Primera línea en negrita con el origen: `**Parcial Recetas (2do cuatri 2026), ej. 2: ...**`.
- Todo el código, las demos y los planteos van en bloques ```` ``` ````; código Haskell con ```` ```haskell ````. Nombres sueltos en línea con `` ` ``.
- Primera persona, tono del usuario, corto. Una pregunta (o dos muy pegadas) por mensaje.
- Sin tablas ni encabezados `#`: Discord no los muestra bien.

## Reglas
- **No responder la duda** en el mensaje ni en el chat, salvo que el usuario lo pida.
- No agregar preguntas que el usuario no hizo, ni "arreglar" su código o planteo: es lo que quiere consultar.
- Si el usuario dice que ya la mandó: estado `enviada`.
- Si cuenta la respuesta: escribirla en `**Respuesta:**` con la fecha, y estado `respondida`. Si cambia una convención del curso (formato de demos, qué baja la nota), ofrecer actualizar la memoria y las skills `profe-pf` y `profe-calificador-pf`.
- Al terminar, decir cuántas dudas hay pendientes y cuál es la primera para mandar.
