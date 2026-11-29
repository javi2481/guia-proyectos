# AGENTS.md — Como trabajamos en este proyecto

Guia para cualquier agente (Claude Code, Codex, Cursor, etc.) y para cualquier persona que se sume.
Vale para proyectos chicos y medianos. Este archivo es corto a proposito: el detalle esta en `guias/`.

## Principio rector: reducir la friccion

Alguien que abre el repo tiene que entender **que hace cada pieza y como se conectan**
sin saltar de archivo en archivo. Todo lo que se agrega se juzga con esa pregunta.

Tres reglas que no se negocian:

1. **Simple antes que ingenioso.** La solucion mas simple que funcione. Nada de capas, patrones ni dependencias "por si acaso".
2. **Cada cosa en su lugar, con un nombre que diga que hace.** Si algo nuevo no encaja claro en una carpeta, esta mal pensado.
3. **El cambio incluye su documentacion y sus tests.** En el mismo PR, no despues.

## Que leer segun lo que vas a hacer

| Si vas a... | Lee primero |
|---|---|
| Crear o mover archivos, nombrar cosas, escribir codigo | [guias/legibilidad.md](guias/legibilidad.md) |
| Decidir donde va una responsabilidad, agregar una dependencia o un servicio | [guias/arquitectura.md](guias/arquitectura.md) |
| Tocar credenciales, configuracion, contenedores o dependencias | [guias/seguridad.md](guias/seguridad.md) |
| Escribir o cambiar logica (siempre con tests) | [guias/testing.md](guias/testing.md) |

No hace falta leer todo: solo la guia de la tarea.

## Como trabajar

- **Entender antes de tocar.** Leer el codigo involucrado y el README antes de proponer cambios.
- **Verificar antes de afirmar.** Si se dice que algo funciona, es porque se corrio (tests, comando, request). Si algo no se pudo verificar, se dice.
- **Cambios chicos y revisables.** Un PR por unidad de trabajo, idealmente menos de 400 lineas cambiadas. Si es mas grande, se parte en PRs encadenados.
- **Commits convencionales** (`feat:`, `fix:`, `refactor:`, `docs:`, `test:`, `ci:`, `chore:`), en el idioma del proyecto, sin firmas ni atribuciones de IA.
- **Confirmar antes de lo irreversible:** borrar, sobrescribir, publicar, hacer push o mergear se hace cuando la persona lo pide.
- **No inventar.** Si falta un dato (una decision de negocio, una credencial, un criterio), se pregunta. Una pregunta a la vez.

## Estructura minima esperada en el README del proyecto

1. Que problema resuelve y como se usa (en 5 lineas).
2. **Estructura**: que hay en cada carpeta, una linea por carpeta.
3. **Como funciona**: el recorrido de los datos de punta a punta (un diagrama simple alcanza).
4. Como instalar, correr y probar.
5. **Convenciones del proyecto**: las reglas de este archivo, resumidas para humanos.

## Adaptar al proyecto

Este archivo es generico. Cada proyecto puede agregar al final una seccion **"Particularidades"**
(stack, comandos, estilo propio del equipo) sin repetir lo que ya dicen las guias.
