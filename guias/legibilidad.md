# Legibilidad: estructura, nombres y codigo limpio

Objetivo: que el proyecto se lea como un libro con indice, no como un rompecabezas.

## 1. Estructura de carpetas

- **Una carpeta, una responsabilidad.** Ejemplo para un proyecto de datos/ML con API:

  | Carpeta | Que va | Que NO va |
  |---|---|---|
  | `src/` | logica del dominio (datos, modelo, reglas) | HTTP, prints de prueba |
  | `app/` | la API: endpoints, contratos, middleware | logica de negocio |
  | `scripts/` | herramientas que se corren a mano | codigo que importa la app |
  | `tests/` | pruebas | datos grandes |
  | `data/`, `models/` | artefactos versionados (DVC u otro) | codigo |
  | `reports/`, `logs/` | lo que se genera al correr (fuera de Git) | nada que haya que versionar |
  | `docs/` | documentos largos (si hacen falta) | lo que ya dice el README |

- **Poca profundidad.** Dos o tres niveles alcanzan. Una carpeta con un solo archivo suele sobrar.
- **Archivos de configuracion de herramientas** (Prometheus, Grafana, CI) juntos por herramienta, no mezclados con codigo.

## 2. Nombres

- **El nombre dice que hace**, sin abrir el archivo: `drift_report.py`, `score_batch.py`, `generate_traffic.py`. Evitar `utils.py`, `helpers.py`, `misc.py`, `new_version.py`, `final2.py`.
- **Verbos para lo que hace algo** (`load_data`, `build_preprocessor`, `predict_batch`), **sustantivos para lo que es algo** (`config.py`, `schemas.py`).
- **Nombres parecidos para cosas distintas, prohibido.** Si existen `predict.py` y `predictor.py`, uno de los dos esta mal nombrado.
- **Tests con el prefijo de la capa que prueban:** `test_api_*`, `test_data_*`, `test_inference_*`, `test_scripts_*`. El nombre del test dice el comportamiento: `test_payload_roto_da_422`.
- **Un mismo concepto, un mismo nombre** en todo el proyecto (no `cliente` en un lado y `customer_row` en otro).

## 3. Cada archivo se explica arriba

En puntos de entrada y modulos con efectos o supuestos importantes, documenta lo que haga falta para responder:

1. **Que hace** (una frase).
2. **De donde toma los datos** y **a donde deja el resultado**.
3. **Quien lo usa** (la API, el CI, una persona a mano).
4. **Como se corre**, si se corre.

Ejemplo:

```python
"""Scoring por lotes: predice un CSV entero con el modelo en produccion.

Lee:  data/scoring/scoring_batch.csv (o --input)
Deja: reports/scoring_predictions.csv (o --output)
Lo usa una persona a mano (no la API).

    python -m scripts.score_batch --input data/scoring/scoring_batch.csv
"""
```

## 4. Un mapa central, siempre al dia

- El README tiene la seccion **Estructura** (una linea por carpeta) y **Como funciona** (el recorrido de los datos).
- **Se actualiza en el mismo PR que agrega o mueve una pieza.** Un mapa viejo es peor que no tener mapa.

## 5. Codigo limpio

- **Una funcion, una cosa.** Si para describirla hace falta un "y", probablemente son dos.
- **Flujo visible.** Deja que el punto de entrada muestre los pasos en orden. Extrae reglas o efectos con un motivo de cambio propio. Documenta unidades, restricciones y supuestos que el nombre o la firma no explican.
- **Una funcion se entiende sin leer su codigo.** Su docstring dice, en lenguaje simple: que recibe, que devuelve (o que escribe) y que pasa si algo falla. Si el comportamiento no es obvio, un ejemplo de una linea.

  ```python
  # Esta funcion sirve para elegir el umbral de decision del modelo
  def elegir_umbral(y_true, y_score, recall_minimo=0.75):
      """Recibe las clases reales y las probabilidades de churn.
      Devuelve el umbral con mayor precision que detecta al menos recall_minimo de los que se van.
      Si no hay positivos o ningun umbral llega al recall, lanza ValueError.
      Ejemplo: elegir_umbral(y, p) -> 0.27
      """
  ```
- **Comentarios que explican el por que**, no que repiten el codigo: `# buckets finos: una prediccion tarda ~10 ms`, no `# sumo 1`.
- **Sin codigo muerto**: nada comentado "por las dudas", nada sin usar, ningun `print` de depuracion. Git ya guarda la historia.
- **Sin numeros magicos:** cada valor que expresa una decision tiene un nombre y un lugar identificable.
- **Una sola fuente de verdad.** Si un dato esta escrito en dos lugares, en algun momento se van a desincronizar. Si no se puede evitar, un test controla que coincidan.
- **Errores claros:** cuando algo falla, el mensaje dice que falta y como arreglarlo (`No esta el modelo. Corre primero: dvc pull`).
- **Formato consistente:** el que ya use el proyecto. No mezclar estilos en un mismo archivo.

## Checklist antes de cerrar un cambio

- [ ] Cada archivo nuevo esta en la carpeta que corresponde y documenta sus supuestos o efectos relevantes.
- [ ] Los nombres dicen que hacen y no se parecen a otros que hacen otra cosa.
- [ ] El README (Estructura / Como funciona / comandos) refleja el cambio.
- [ ] No quedo codigo muerto, comentado ni prints de prueba.
