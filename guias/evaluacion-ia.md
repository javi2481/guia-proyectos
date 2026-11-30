# Evaluacion de sistemas con IA: medir antes de afirmar

Objetivo: que cada cambio en un sistema con LLM, RAG o agentes se decida con numeros y no con "me parece
que responde mejor". Los tests de [testing](testing.md) prueban la logica determinista; esta guia cubre lo
probabilistico.

## 1. Evaluacion primero (EDD)

- **Antes de construir, definir como se va a medir.** Que es una buena respuesta, con que preguntas se prueba
  y que numero alcanza. Si no se puede medir, no se puede mejorar.
- **Volver testeables los requisitos implicitos.** "Que no invente", "que cite la fuente", "que diga no se":
  cada uno se convierte en un caso del golden set o en un criterio escrito.
- **Cada cambio es una hipotesis.** Se corre la evaluacion antes y despues, y se compara contra una linea base.

## 2. Golden set

- **Preguntas reales o realistas**, con la respuesta o el documento esperado revisado por una persona.
- **Mezcla de casos:** los que nombran terminos exactos, los parafraseados, los dificiles y un 10 a 20 % fuera
  de alcance (la respuesta correcta es "no se").
- **Tamano:** 20 a 30 casos como minimo para comparar versiones. Con 5, cada caso pesa un 20 %.
- **Versionado en el repo** (por ejemplo `eval/golden_set.json`) y fijo durante una comparacion.
- **Crece con los errores:** cada fallo encontrado en uso real se agrega como caso nuevo. Los casos generados
  con un LLM se revisan con el mismo rigor que los reales.
- **No se usa para ajustar parametros y medir a la vez.** Si se ajusta mirando el golden set, se reserva una
  parte que no se mira hasta el final.

## 3. Experimentos

- **Una variable por vez:** chunk size, k, modelo, prompt o pesos. Si cambian dos, no se sabe cual movio el numero.
- **Registro de experimentos** en el README o en `eval/experimentos.md`:

  | Version | Cambio | Metrica antes | Metrica despues | Decision |
  |---|---|---|---|---|
  | v2 | tokenizador propio en BM25 | P@5 0.76 | P@5 0.84 | se queda |

- **Analisis de errores obligatorio:** despues de cada corrida, mirar a mano los casos que fallaron. El
  promedio no dice por que falla; los ejemplos si.

## 4. Que medir

| Capa | Metricas | Pregunta |
|---|---|---|
| Recuperacion | Recall@k, Precision@k, nDCG, MRR | ¿Trajo lo necesario y lo puso arriba? |
| Respuesta | fidelidad al contexto, relevancia, tasa de "no se" correcta | ¿Respondio bien con lo que trajo? |
| Operacion | latencia p50 / p95, costo por consulta, tasa de error | ¿Es usable y sostenible? |

- **Medir cada capa por separado.** Si la respuesta es mala, primero revisar si la recuperacion trajo la
  informacion; cambiar el prompt cuando el problema es la busqueda no sirve.
- **LLM como juez:** solo despues de calibrarlo contra 20 o 30 juicios humanos, con preguntas binarias y
  criterio escrito, y con el modelo juez y su prompt fijos.

## 5. Reportar resultados

- **Siempre con el tamano de la muestra:** "Recall@5 = 0.90 (n = 30)", no "Recall@5 = 0.90".
- **Con el techo de la metrica** cuando lo hay (por ejemplo, Precision@5 no llega a 1 si el documento tiene
  menos de 5 chunks).
- **Por grupo o tipo de caso,** no solo el promedio: un promedio bueno puede esconder un tipo de pregunta que
  falla siempre.
- **Lo que no se pudo verificar se dice.**

## 6. En CI y en produccion

- **La evaluacion es una barrera:** un script (`evaluate.py` o similar) que falla si una metrica baja de un
  umbral acordado y justificado. Corre en cada PR que toque prompts, chunking, modelos o datos.
- **Separar en CI** lo que no usa red (tests de metricas, de parsing) de lo que llama a APIs pagas (la
  evaluacion completa), que puede correr solo en la rama principal o a mano.
- **En produccion se loguea** la pregunta, los ids recuperados, sus puntajes, la latencia y el costo, sin datos
  personales innecesarios (ver [seguridad](seguridad.md)). Con eso se reevalua con trafico real y se detecta
  cuando el sistema empieza a degradarse.

## Checklist antes de cerrar un cambio

- [ ] El golden set existe, esta versionado y cubre casos fuera de alcance.
- [ ] El cambio se comparo contra la linea base, una variable por vez.
- [ ] Se miraron a mano los casos que fallaron.
- [ ] Los resultados se reportan con n y por tipo de caso.
- [ ] La metrica principal tiene umbral en CI.
