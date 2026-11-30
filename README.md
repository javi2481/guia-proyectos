# guia-proyectos

Mi convencion para escribir proyectos chicos y medianos: estructura, nombres, codigo limpio,
arquitectura, seguridad y testing. Sirve para personas y para cualquier agente de IA.

## Que hay

```text
guia-proyectos/
├── AGENTS.md            # el archivo principal: principios y que leer segun la tarea
├── CLAUDE.md            # una linea: importa AGENTS.md (para Claude Code)
├── guias/               # convenciones para proyectos (se copian a cada proyecto)
│   ├── legibilidad.md   # estructura, nombres, encabezados, mapa, codigo limpio
│   ├── diseno.md        # problema, alcance, criterios de aceptacion, specs con agentes (SDD)
│   ├── arquitectura.md  # capas, configuracion, contratos, ADRs, sistemas con LLM
│   ├── seguridad.md     # secretos, datos, contenedores, riesgos de LLM (OWASP)
│   ├── testing.md       # TDD (tambien con agentes), tipos de test, CI
│   └── evaluacion-ia.md # golden set, experimentos, metricas y evaluacion en CI (EDD)
├── plantillas/          # documentos para completar en cada proyecto
│   ├── adr.md                 # registro de una decision de arquitectura
│   ├── resumen-ejecutivo.md   # una pagina para quien decide
│   ├── matriz-decisiones.md   # RAG vs fine-tuning, base vectorial, modelo, agente vs flujo
│   └── estimacion-costos.md   # formulas y palancas de costo de un sistema con LLM
├── guia-rag/            # guia de estudio de RAG (curso AI Engineering), un archivo por tema
└── guia-ml/             # guia de estudio de machine learning (Aprendizaje Automatico II, ISTEA)
```

Tres tipos de contenido, con usos distintos:

| Carpeta | Que es | Se copia a los proyectos |
|---|---|---|
| `guias/` | Reglas de trabajo que leen personas y agentes | Si |
| `plantillas/` | Documentos para completar (ADR, resumen ejecutivo, costos) | Se copia la plantilla que se use |
| `guia-rag/`, `guia-ml/` | Material de estudio | No |

`AGENTS.md` es el nombre que leen la mayoria de los agentes (Codex, Cursor, Gemini, etc.).
Claude Code lee `CLAUDE.md`, que solo importa `AGENTS.md`: asi no hay dos versiones.

## Por donde empezar

- **Proyecto nuevo:** empeza por [diseno](guias/diseno.md) y segui con arquitectura y testing para el primer recorrido completo.
- **Cambio existente:** lee AGENTS.md, ubica el comportamiento y sus consumidores, y consulta las guias que apliquen.

## Como usarla en un proyecto nuevo

Copiar `AGENTS.md`, `CLAUDE.md` y `guias/` a la raiz del proyecto, y agregar al final de `AGENTS.md`
una seccion "Particularidades" con lo propio del proyecto (stack, comandos, estilo).

```bash
cp -r ~/guia-proyectos/{AGENTS.md,CLAUDE.md,guias} mi-proyecto/
```

Si un proyecto no puede llevar archivos de agentes en el repo, la guia igual aplica:
el `CLAUDE.md` global de la maquina apunta a esta carpeta.

## Como mantenerla

- Corta a proposito: si una guia pasa de ~150 lineas, se recorta o se parte.
- Se cambia cuando un proyecto enseña algo nuevo. Cada cambio, un commit que diga que se aprendio.
