# AGENTS.md — Cómo trabajamos

Guía para cualquier agente (Claude Code, Codex, Cursor, etc.) y para cualquier persona que se sume.
Vale para proyectos chicos y medianos, en cualquier lenguaje o stack. Este archivo es corto a propósito: el detalle está en `guias/`.

Los nombres de herramientas, carpetas o frameworks que aparecen en las guías son **ejemplos**, no requisitos.
Si el lenguaje o el framework del proyecto tiene una convención propia, gana la convención.

## Principio rector: reducir la fricción

Alguien que abre el repo tiene que entender **qué hace cada pieza y cómo se conectan**
sin saltar de archivo en archivo. Todo lo que se agrega se juzga con esa pregunta.

Tres reglas que no se negocian:

1. **Simple antes que ingenioso.** La solución más simple que funcione. Nada de capas, patrones ni dependencias "por si acaso".
2. **Cada cosa en su lugar, con un nombre que diga qué hace.** Si algo nuevo no encaja claro en ningún lugar, frená y revisá si el problema es la pieza o la estructura.
3. **El cambio incluye su documentación y sus tests.** En el mismo PR, no después.

## Qué leer según lo que vas a hacer

| Si vas a... | Leé primero |
|---|---|
| Definir una funcionalidad o iniciar un proyecto | [guias/diseno.md](guias/diseno.md) |
| Crear o mover archivos, nombrar cosas, escribir código | [guias/legibilidad.md](guias/legibilidad.md) |
| Decidir dónde va una responsabilidad, agregar una dependencia o un servicio | [guias/arquitectura.md](guias/arquitectura.md) |
| Tocar credenciales, configuración, contenedores o dependencias | [guias/seguridad.md](guias/seguridad.md) |
| Escribir o cambiar lógica (siempre con tests) | [guias/testing.md](guias/testing.md) |

No hace falta leer todo: solo la guía de la tarea. Para arrancar documentos nuevos hay [plantillas/](plantillas/).

## Cómo trabajar

- **Entender antes de tocar.** Leé el código involucrado y el README antes de proponer cambios.
- **Actuar según el riesgo:**
  - **Leer** (archivos, comandos que no cambian nada): libre.
  - **Escribir dentro del alcance acordado:** avisá en una línea qué vas a cambiar.
  - **Irreversible o fuera del alcance** (borrar, sobrescribir, instalar, llamar a un servicio externo, publicar, hacer push o mergear): mostrá el comando, con los secretos ocultos, y esperá un sí.
- **Dar seguimiento.** Si un resultado cambia el rumbo o deja algo sin verificar, explicá qué pasó antes de seguir. Si te piden parar, no inicies otra acción hasta que te indiquen continuar.
- **Verificar antes de afirmar.** Si se dice que algo funciona, es porque se corrió (tests, comando, request). Si algo no se pudo verificar, se dice.
- **Cambios chicos y revisables.** Un PR por unidad de trabajo. Si puede dividirse sin romper el comportamiento, usá PRs encadenados.
- **Commits convencionales** (`feat:`, `fix:`, `refactor:`, `docs:`, `test:`, `ci:`, `chore:`), en el idioma del proyecto, sin firmas ni atribuciones de IA.
- **No inventar.** Si falta un dato (una decisión de negocio, una credencial, un criterio), se pregunta. Una pregunta a la vez.

## Definición de terminado

Un cambio está listo cuando:

- [ ] Hace lo que pide la especificación, incluidos los casos de fallo.
- [ ] Cada comportamiento nuevo tiene su test, escrito antes del código, y la suite pasa en local y en CI.
- [ ] Cada archivo nuevo está donde corresponde, con un nombre que dice qué hace.
- [ ] No quedó código muerto, comentado ni prints de depuración.
- [ ] El README (Estructura, Cómo funciona, comandos) refleja el cambio.
- [ ] Ningún secreto en el diff, el historial ni la imagen; logs sin datos personales innecesarios.
- [ ] Las decisiones no obvias quedaron escritas (README, encabezado del archivo o PR).

Cada guía tiene el detalle de su parte.

## Estructura mínima del README del proyecto

Plantilla en [plantillas/README.md](plantillas/README.md).

1. Qué problema resuelve y cómo se usa (en 5 líneas).
2. **Estructura**: qué hay en cada carpeta, una línea por carpeta.
3. **Cómo funciona**: el recorrido de los datos de punta a punta (un diagrama simple alcanza).
4. Cómo instalar, correr y probar.
5. **Convenciones del proyecto**: las reglas de este archivo, resumidas para humanos.

## Particularidades del proyecto

Lo propio de cada proyecto (stack, comandos, estilo del equipo, excepciones a estas guías) va en el
`AGENTS.md` de la raíz del proyecto, no acá. Si algo no coincide, manda el `AGENTS.md` del proyecto.

Esta carpeta no se edita dentro de un proyecto: si aprendiste algo que sirve para todos, se cambia en la guía central
y se vuelve a sincronizar (ver el README de la guía).
