# guia-proyectos

Mi metodología para escribir proyectos chicos y medianos, en cualquier lenguaje o stack:
estructura, nombres, código limpio, arquitectura, diseño, seguridad y testing.
Sirve para personas y para cualquier agente de IA.

## Qué hay

```text
guia-proyectos/
├── AGENTS.md            # el archivo principal: principios, qué leer según la tarea, definición de terminado
├── CLAUDE.md            # una línea: importa AGENTS.md (para Claude Code)
├── guias/
│   ├── diseno.md        # problema, alcance, ejemplos y criterios de aceptación
│   ├── legibilidad.md   # estructura, nombres, encabezados, mapa, código limpio
│   ├── arquitectura.md  # capas, configuración, contratos, dependencias, simplicidad
│   ├── seguridad.md     # secretos, datos, contenedores, dependencias, servicio
│   └── testing.md       # TDD, tipos de test, CI
├── plantillas/
│   ├── spec.md          # especificación de un cambio
│   ├── README.md        # README de un proyecto con las secciones que pide la guía
│   ├── AGENTS.md        # AGENTS.md de un proyecto: apunta a la guía y suma sus particularidades
│   └── CLAUDE.md        # importa los dos AGENTS.md
└── scripts/
    └── instalar.sh      # instala o actualiza la guía en un proyecto
```

`AGENTS.md` es el nombre que leen la mayoría de los agentes (Codex, Cursor, Gemini, etc.).
Claude Code lee `CLAUDE.md`, que solo importa `AGENTS.md`: así no hay dos versiones.

Los ejemplos de las guías (carpetas, herramientas, frameworks) son ilustrativos. Si el lenguaje o el framework
tiene una convención propia, gana la convención.

## Cómo usarla en un proyecto

```bash
~/guia-proyectos/scripts/instalar.sh mi-proyecto/
```

Eso deja en el proyecto:

```text
mi-proyecto/
├── AGENTS.md    # del proyecto: apunta a guia/ y tiene las "Particularidades" (stack, comandos, excepciones)
├── CLAUDE.md    # importa AGENTS.md y guia/AGENTS.md
└── guia/        # copia de esta guía, con un archivo VERSION; no se edita a mano
```

`AGENTS.md` y `CLAUDE.md` solo se crean si no existen. Volver a correr el script actualiza `guia/` sin tocar lo del proyecto.

Si un proyecto no puede llevar archivos de agentes en el repo, la guía igual aplica:
el `CLAUDE.md` global de la máquina apunta a esta carpeta.

## Por dónde empezar

- **Proyecto nuevo:** empezá por [diseño](guias/diseno.md) y seguí con arquitectura y testing para el primer recorrido completo.
- **Cambio existente:** leé AGENTS.md, ubicá el comportamiento y sus consumidores, y consultá las guías que apliquen.

## Cómo mantenerla

- Corta a propósito: si una guía pasa de ~150 líneas, se recorta o se parte.
- Se cambia acá, nunca en la copia de un proyecto. Cuando un proyecto enseña algo que sirve para todos,
  se sube a esta guía y se vuelve a correr `instalar.sh` en los proyectos.
- Cada cambio, un commit que diga qué se aprendió.
- Estilo: español rioplatense (voseo), con tildes. Los nombres de archivos, sin tildes ni ñ.
