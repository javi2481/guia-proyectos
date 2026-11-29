# <nombre-del-proyecto>

<!-- Qué problema resuelve y cómo se usa, en 5 líneas como máximo. -->

## Estructura

<!-- Una línea por carpeta. Se actualiza en el mismo PR que agrega o mueve una pieza. -->

```text
src/        reglas del negocio
api/        endpoints: validan, delegan y responden
tests/      pruebas
scripts/    tareas que se corren a mano
```

## Cómo funciona

<!-- El recorrido de los datos de punta a punta. Un diagrama simple alcanza. -->

```text
pedido HTTP → api/ valida → src/ decide → base de datos → respuesta
```

## Instalar, correr y probar

```bash
# instalar
# correr
# probar
```

## Configuración

<!-- Variables de entorno: nombre, para qué sirve, valor por defecto. Los valores reales van en .env, nunca acá. -->

| Variable | Para qué | Por defecto |
|---|---|---|
| | | |

## Convenciones

<!-- Las reglas de AGENTS.md resumidas para humanos, más lo propio del proyecto. -->

- Simple antes que ingenioso.
- Cada cambio llega con sus tests y su documentación.
- Commits convencionales (`feat:`, `fix:`, `docs:`...).
