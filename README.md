# guia-proyectos

Skills reutilizables para diseñar, implementar y verificar cambios de software con agentes de IA. Sirven para proyectos chicos y medianos, desde una automatización o un e-commerce hasta una aplicación de datos, ML o RAG.

## Cómo empezó y en qué se convirtió

1. **Guía de trabajo.** El proyecto empezó como una forma de ordenar repositorios y acordar buenas prácticas de legibilidad, arquitectura, seguridad y testing. `AGENTS.md` reunía las reglas comunes y `CLAUDE.md` las importaba para Claude Code.
2. **Referencias y plantillas.** Se incorporaron plantillas para decisiones de arquitectura, resúmenes y estimación de costos, una guía para evaluar sistemas de IA y material de estudio de ML y RAG.
3. **Repositorio de skills.** El piloto actual convierte esas prácticas en tres procedimientos que se pueden invocar durante el trabajo. Cada skill explica cuándo usarla, qué pasos seguir y qué evidencia dejar. Las guías y plantillas sirven para profundizar cuando la tarea lo requiere.

## Catálogo

| Skill | Cuándo usarla | Qué entrega |
|---|---|---|
| [Diseñar un cambio](.agents/skills/disenar-cambio/SKILL.md) | Antes de cambiar un comportamiento o integrar un servicio | Una especificación breve con alcance, responsabilidades, contratos y criterios de aceptación verificables. |
| [Implementar con TDD](.agents/skills/implementar-con-tdd/SKILL.md) | Para incorporar lógica, corregir un bug o fijar una regresión | Un cambio probado en el punto de entrada habitual, con evidencia del rojo, el verde y las regresiones ejecutadas. |
| [Verificar documentación oficial](.agents/skills/verificar-documentacion/SKILL.md) | Antes de usar una API, SDK, framework o función cuya compatibilidad depende de la versión | La versión detectada, referencias oficiales y un patrón compatible. Puede usar Context7 para ubicar referencias y confirmarlas en la fuente oficial. |

Por ejemplo, para importar facturas de una droguería, podés empezar por diseñar qué pasa si el sistema de gestión confirma tarde, consultar el contrato oficial de la API y comprobar con una prueba que el reintento no duplique el movimiento de inventario.

## Cómo usar las skills en otro proyecto

1. En **Codex**, copiá las carpetas elegidas a `.agents/skills/` del proyecto. En **Claude Code**, ubicalas en `.claude/skills/`. Conservá el nombre de cada carpeta y su archivo `SKILL.md`.
2. Si querés disponer de las referencias que enlazan las skills, copiá [`guias/`](guias/) a la raíz del proyecto. Cuando el repo ya tenga instrucciones propias, integrá las reglas que correspondan en su [`AGENTS.md`](AGENTS.md). El [`CLAUDE.md`](CLAUDE.md) de este repo muestra cómo importar ese archivo desde Claude Code.
3. Pedile al agente que use la skill por nombre y pasale el contexto del cambio. Por ejemplo, «Usá `disenar-cambio` para definir cómo reintentar una factura sin duplicar el inventario».

La regla de auditoría vive en [`AGENTS.md`](AGENTS.md). Antes de cada comando Bash, el agente muestra el comando con los secretos ocultos y explica en una o dos líneas qué hará y por qué. Si le pedís una pausa, informa qué llegó a ejecutar y espera tu indicación para retomar.

## Material de referencia

- [`guias/`](guias/) reúne diseño, arquitectura, legibilidad, seguridad, testing y evaluación de IA.
- [`plantillas/`](plantillas/) contiene formatos para registrar decisiones, resumir propuestas y estimar costos.
- [`guia-ml/`](guia-ml/) y [`guia-rag/`](guia-rag/) reúnen material de estudio de machine learning y RAG.

## Estado del piloto

Se verificaron la estructura de los tres archivos `SKILL.md` y sus enlaces internos. Las evaluaciones de activación y comportamiento con Skill Creator de Anthropic están pendientes. Los casos y criterios para comparar al agente con y sin cada skill están en el [informe del piloto](docs/piloto-skills.md).
