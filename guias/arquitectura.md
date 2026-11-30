# Arquitectura y diseño: separar responsabilidades sin sobreingenieria

Objetivo: que cada pieza se pueda entender, probar y cambiar sola.

## 1. Capas

Un proyecto chico o mediano suele tener estas capas. Distingui el recorrido de la operacion de las dependencias entre modulos:

```
entrada (API, CLI, scripts)  →  logica del dominio (src/)  →  datos y artefactos
            ↓
   observabilidad (logs, metricas) va APARTE, enganchada desde afuera
```

- **La logica del dominio no sabe de HTTP.** `src/` no importa FastAPI. La API traduce el request, llama a `src/` y traduce la respuesta.
- **La entrada no tiene logica de negocio.** Un endpoint valida, delega y responde. Si un endpoint tiene un `if` de negocio, ese `if` va en `src/`.
- **Lo transversal va aparte.** Logs, metricas, autenticacion: en su propio modulo (`observability.py`, `middleware.py`), enganchados con una linea. El codigo del dominio no se "ensucia".
- **Las herramientas manuales** (`scripts/`) usan la logica de `src/`, no la duplican.

## 2. Configuracion

- **Una fuente por decision compartida.** Las reglas viven junto al comportamiento que gobiernan y los contratos definen campos, tipos y restricciones.
- **Lo que cambia entre entornos va por variable de entorno**, con un valor por defecto que sirva para desarrollo local (`MODEL_PATH`, `LOG_PATH`, URIs). El codigo no tiene rutas absolutas.
- **Cargar y validar la configuracion de entorno al iniciar el proceso o la tarea.** Pasa los valores a las piezas que los necesitan para poder probarlas con otra configuracion.

## 3. Contratos

- **Las fronteras tienen contrato explicito:** entrada y salida de la API (Pydantic o similar), columnas de un CSV, formato de un archivo de metadata.
- **Fallar temprano y claro:** si falta algo necesario al arrancar (un modelo, una config), el servicio no arranca. Mejor no arrancar que responder mal.

## 4. Dependencias

- **Cada dependencia nueva se justifica.** Antes de agregarla: ¿lo resuelve la libreria estandar o algo que ya esta?
- **Versiones fijas** en `requirements.txt` (o equivalente). Nada de `latest`.
- **Si dos herramientas chocan** (por ejemplo, versiones incompatibles de numpy), van en entornos separados con su propio archivo de dependencias, no se fuerza una sola.
- **Lo que no necesita produccion no va en la imagen** (notebooks, herramientas de analisis, tests).

## 5. Simplicidad (la regla mas importante)

Señales de sobreingenieria, a evitar:

- Una clase o interfaz con una sola implementacion "por si mañana hay otra".
- Un patron (factory, strategy, plugin) para resolver algo que hoy es un `if`.
- Configuracion para cosas que nunca cambian.
- Un servicio extra (cola, base de datos, cache) que el problema actual no necesita.
- Abstraer despues de ver el codigo **una** vez. Extrae cuando haya una regla compartida, un efecto que convenga aislar o un motivo de cambio independiente.

Cuando hay dos caminos, se elige el que una persona nueva entiende mas rapido, y se anota el por que en el PR o en el README.

## 6. Decisiones

- Las decisiones que no son obvias (por que un entorno aparte, por que este umbral, por que no esta libreria) **se escriben** en el README, en el encabezado del archivo o en el PR. Una o dos lineas alcanzan.
- Si una decision cambia algo que ya estaba entregado o documentado, se actualiza esa documentacion en el mismo cambio.
- **Decisiones grandes** (elegir una base de datos, un proveedor de modelos, una topologia de agentes): un ADR corto en `docs/adr/NNNN-titulo.md` con contexto, decision, alternativas descartadas y consecuencias. Plantilla en `plantillas/adr.md` de la guia. Se escribe cuando alguien que quiera cambiar la decision despues va a necesitar saber por que se tomo.

## 7. Sistemas con LLM, RAG o agentes

- **El flujo de control es nuestro.** El bucle del agente, los pasos y las condiciones de parada se ven en el codigo; un framework se usa si simplifica, no para esconder la logica.
- **Agentes chicos y enfocados**, con herramientas acotadas. Si un agente hace de todo, se parte.
- **Siempre un tope:** maximo de pasos, de reintentos y de tokens por pedido. Sin tope, un bucle cuesta plata.
- **Modelo, indice y parametros por variable de entorno** (`MODEL_NAME`, `INDEX_NAME`, `TOP_K`), nunca escritos en el codigo.
- **Las salidas del modelo se validan** con un contrato (Pydantic) antes de usarlas, igual que cualquier entrada externa.
- **Ingesta idempotente:** ids deterministas, y borrar por documento antes de volver a subir para no dejar fragmentos viejos.
- **Cambios de indice sin caida:** se construye un indice o namespace nuevo y se cambia el puntero (alias o variable) cuando la evaluacion da bien. El anterior se conserva hasta confirmar.
- **Observabilidad desde el dia uno:** cada pedido deja una traza con los pasos, la latencia y el costo (ver [evaluacion-ia](evaluacion-ia.md)).
