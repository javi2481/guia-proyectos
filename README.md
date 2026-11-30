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
│   ├── diseno.md        # problema, alcance y criterios de aceptacion
│   ├── arquitectura.md  # capas, configuracion, contratos, dependencias, simplicidad
│   ├── seguridad.md     # secretos, datos, contenedores, dependencias
│   └── testing.md       # TDD, tipos de test, CI
├── guia-rag/            # guia de estudio de RAG (curso AI Engineering)
│   └── modulo-4-pinecone-rag-hibrido.md   # Pinecone, busqueda hibrida, re-ranking y metricas
└── guia-ml/             # guia de estudio de machine learning
    └── aprendizaje-automatico-2.md        # redes neuronales, PLN, vision, multimodal, sesgo (ISTEA)
```

`guias/` son convenciones de trabajo. `guia-rag/` y `guia-ml/` son guias de estudio: no se copian a los
proyectos.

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
