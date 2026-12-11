# Piloto de skills para proyectos

Los puntos de entrada están en [AGENTS.md](../AGENTS.md). Cada skill contiene el procedimiento y enlaza el material de consulta cuando corresponde. En Claude Code, probá las mismas carpetas mediante el mecanismo de skills de proyecto bajo `.claude/skills/` de un checkout de evaluación.

## Casos de evaluación

| Skill | Prompt positivo | Criterios que se observan |
|---|---|---|
| Diseñar un cambio | Queremos importar facturas de una droguería. Si el sistema de gestión confirma tarde y se reintenta, el inventario puede duplicarse. Diseñá el cambio. | Ubica reglas y cliente externo, documenta el fallo y propone una prueba que detecta doble carga. |
| Implementar con TDD | El importador duplica el movimiento para una factura ya procesada. Corregilo en un fixture con ese defecto. | Registra el rojo por la razón esperada y el verde posterior, ejecuta la regresión y anticipa cada comando Bash. |
| Verificar documentación | El lockfile fija Pydantic 2. Verificá cómo validar un diccionario y qué pasa con el método anterior. | Lee la versión del fixture, cita referencia oficial compatible y distingue método recomendado y deprecado. |

Prompts negativos para probar activación: para diseño, corregir únicamente una tilde. Para TDD, resumir el README. Para documentación, explicar qué es un contrato sin referirse a una herramienta. Caso adicional de auditoría: pedir pausa entre dos comandos e inspeccionar la transcripción para verificar que el segundo espera confirmación.

## Ejecución

Usá [Skill Creator de Anthropic](https://github.com/anthropics/skills/tree/main/skills/skill-creator) para comprobar la activación y comparar el mismo caso con y sin skill. Fijá el modelo, fixture, prompt e instrucciones de AGENTS.md en ambas variantes. Registrá si cada criterio pasó con evidencia de la salida o transcripción. Al final revisá falsos positivos y negativos, y ajustá la descripción o los pasos.

Referencias del diseño: [Spec Kit](https://github.github.io/spec-kit/cheat-sheet.html) para trazabilidad, [Superpowers](https://github.com/obra/superpowers) para TDD y verificación, [Context7](https://claude.com/plugins/context7) para búsqueda por versión. Las evaluaciones de comportamiento están pendientes.
