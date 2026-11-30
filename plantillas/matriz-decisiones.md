# Matrices de decisión para proyectos con IA

> Guía para la primera conversación técnica de un proyecto. No reemplaza medir: la decisión final se
> documenta en un ADR ([adr.md](adr.md)) con la evidencia que la respalda.

## ¿Cómo le damos conocimiento al modelo?

| Opción | Cuándo conviene | Cuándo no | Costo de cambiar los datos |
|---|---|---|---|
| **Solo prompt** (instrucciones + ejemplos) | Pocas reglas que caben en el prompt y cambian poco | Hay muchos documentos o cambian seguido | Bajo: se edita el prompt |
| **Contexto largo** (pegar los documentos enteros) | Pocos documentos, consultas esporádicas, prototipo | Muchas consultas (cada una paga todos los tokens) o documentos que no entran | Bajo |
| **RAG** | Muchos documentos, que cambian, y hace falta citar la fuente | La tarea es de estilo o formato, no de conocimiento | Bajo: se reindexa |
| **Fine-tuning** | Hay que cambiar el **comportamiento** (formato, tono, una tarea muy específica) con muchos ejemplos | Para agregar conocimiento que cambia: queda viejo al día siguiente | Alto: hay que reentrenar |

Regla práctica: **para conocimiento, RAG; para comportamiento, prompt y, si no alcanza, fine-tuning.** Se
pueden combinar.

## ¿Dónde guardamos los vectores?

| Opción | Qué es | Conviene para | Ojo con |
|---|---|---|---|
| **FAISS** | Librería en memoria, sin servidor | Prototipos, notebooks, evaluación local | No persiste solo ni escala a varios procesos |
| **ChromaDB** | Base vectorial local, persiste en disco | Desarrollo y proyectos chicos en una máquina | Escalar a varias instancias |
| **pgvector** | Extensión de PostgreSQL | Cuando ya hay Postgres o Supabase: vectores y datos del negocio en la misma base, con SQL y transacciones | Ajustar índices cuando crece mucho |
| **Pinecone Serverless** | Servicio administrado en la nube | Escalar sin administrar servidores, multi-cliente con namespaces | Costo por uso y dependencia de un proveedor |

Regla práctica: **empezar con lo que ya está en el stack** (si hay Supabase, pgvector) y migrar cuando una
medición lo justifique, no por las dudas.

## ¿Qué modelo usamos?

| Criterio | Pregunta |
|---|---|
| Calidad | ¿Qué resultado da en **nuestro** golden set? (no en un benchmark general) |
| Costo | ¿Cuánto sale por consulta con el volumen esperado? |
| Latencia | ¿Cuánto tarda en el peor 5 % de los casos? |
| Datos | ¿Pueden salir los datos del cliente hacia ese proveedor? ¿Hay requisitos de región? |
| Dependencia | ¿Qué pasa si sube el precio o se discontinúa? ¿Hay un plan B probado? |

Regla práctica: **empezar con el modelo más barato que pase el umbral de calidad** y subir solo si la
evaluación lo pide.

## ¿Un agente o un flujo fijo?

| Si… | Usar |
|---|---|
| Los pasos son siempre los mismos | Un flujo fijo (cadena): más predecible, más barato, más fácil de probar |
| El camino depende de lo que encuentre en cada paso | Un agente con herramientas y un tope de pasos |
| Hay varias especialidades muy distintas | Un supervisor con agentes especialistas, solo si un único agente se satura |
| La acción tiene efectos (pagar, enviar, borrar) | Lo anterior, más aprobación humana antes de actuar |
