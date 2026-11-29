# Arquitectura y diseño: separar responsabilidades sin sobreingeniería

Objetivo: que cada pieza se pueda entender, probar y cambiar sola.

## 1. Capas

Un proyecto chico o mediano suele tener estas capas. Distinguí el recorrido de una operación de las dependencias entre módulos:

```
entrada (API, CLI, UI, tareas)  →  dominio (reglas del negocio)  →  adaptadores (base de datos, archivos, servicios externos)

lo transversal (logs, métricas, autenticación) va APARTE, enganchado desde afuera
```

- **El dominio no sabe de la entrada.** El código de reglas no importa el framework web, la librería de CLI ni el ORM. La entrada traduce el pedido, llama al dominio y traduce la respuesta.
- **La entrada no tiene lógica de negocio.** Un endpoint o un comando valida, delega y responde. Si tiene un `if` de negocio, ese `if` va en el dominio.
- **Los efectos quedan en el borde.** Leer o escribir en la base, en disco o en la red pasa en los adaptadores. El dominio recibe datos y devuelve decisiones; así se prueba sin infraestructura.
- **Lo transversal va aparte.** Logs, métricas y autenticación viven en su propio módulo (un middleware, un decorador, un interceptor), enganchados con una línea. El código del dominio no se "ensucia".
- **Las herramientas manuales** (`scripts/`) usan la lógica del dominio, no la duplican.

## 2. Configuración

- **Una fuente por decisión compartida.** Las reglas viven junto al comportamiento que gobiernan, y los contratos definen campos, tipos y restricciones.
- **Lo que cambia entre entornos va por variable de entorno**, con un valor por defecto que sirva para desarrollo local (`DATABASE_URL`, `LOG_LEVEL`, `PUERTO`). El código no tiene rutas absolutas ni URLs de producción escritas a mano.
- **Cargar y validar la configuración al iniciar el proceso.** Pasá los valores a las piezas que los necesitan (en vez de que cada una lea el entorno), así se pueden probar con otra configuración.

## 3. Contratos

- **Las fronteras tienen contrato explícito:** la entrada y salida de una API, el formato de un archivo, las columnas de un CSV, el mensaje de una cola. Un esquema validado (por ejemplo Pydantic, Zod, JSON Schema, OpenAPI) o tipos que el compilador controle.
- **Fallar temprano y claro:** si falta algo necesario al arrancar (una configuración, una conexión, un archivo), el servicio no arranca. Mejor no arrancar que responder mal.
- **Cambiar un contrato es cambiar a sus consumidores.** Antes de tocarlo, ubicá quién lo usa y decidí si el cambio es compatible o necesita una versión nueva.

## 4. Dependencias

- **Cada dependencia nueva se justifica.** Antes de agregarla: ¿lo resuelve la librería estándar o algo que ya está?
- **Versiones fijas con lockfile** (`package-lock.json`, `uv.lock`, `poetry.lock`, `Cargo.lock`, `go.sum` o el del ecosistema). Fijar solo las dependencias directas no alcanza: las transitivas también cambian. Nada de `latest`.
- **Si dos herramientas chocan** (versiones incompatibles de una misma librería), van en entornos separados, cada uno con su archivo de dependencias. No se fuerza una sola.
- **Lo que no necesita producción no va en producción:** dependencias de desarrollo y de test separadas de las de ejecución.

## 5. Simplicidad (la regla más importante)

Señales de sobreingeniería, a evitar:

- Una clase o interfaz con una sola implementación "por si mañana hay otra".
- Un patrón (factory, strategy, plugin) para resolver algo que hoy es un `if`.
- Configuración para cosas que nunca cambian.
- Un servicio extra (cola, base de datos, caché, microservicio) que el problema actual no necesita.
- Abstraer después de ver el código **una** vez. Extraé cuando haya una regla compartida, un efecto que convenga aislar o un motivo de cambio independiente.

Cuando hay dos caminos, se elige el que una persona nueva entiende más rápido, y se anota el por qué en el PR o en el README.

## 6. Decisiones

- Las decisiones que no son obvias (por qué un entorno aparte, por qué este límite, por qué no esta librería) **se escriben** en el README, en el encabezado del archivo o en el PR. Una o dos líneas alcanzan.
- Si una decisión es grande o difícil de revertir, merece un registro corto propio (`docs/decisiones/`): contexto, opciones, elección y por qué.
- Si una decisión cambia algo que ya estaba entregado o documentado, esa documentación se actualiza en el mismo cambio.
