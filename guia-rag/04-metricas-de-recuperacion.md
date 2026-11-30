# Métricas de recuperación

[← Índice de la guía](README.md)

## Métricas de recuperación

### Qué significa "@k"

**[ampliación]** "@k" se lee "en los primeros k": la métrica solo mira los primeros k resultados.
La k la elegís vos y tiene que coincidir con **cuántos resultados usa de verdad esa etapa**. En la
pre-entrega, k = 5 porque la consigna pide el top-5 (constante `K` en `evaluate.py`). En Pinecone,
cada vector es un chunk: "traer 50 vectores" y "traer 50 chunks" es lo mismo.

### El ejemplo base

En la base hay **3 chunks útiles** (el documento de CORS tiene 3 chunks). La etapa 1 trae 50 chunks:
3 son de CORS y 47 son ruido.

| Métrica | Pregunta | Cuenta | Resultado |
|---|---|---|---:|
| **Recall@50** | de lo útil que existe, ¿cuánto entró? | 3 / 3 (divide por lo útil que existe) | 1.00 |
| **Precision@50** | de lo que traje, ¿cuánto sirve? | 3 / 50 (divide por lo que se trajo) | 0.06 |
| **Precision@10** (después del reranker) | | 3 / 10 | 0.30 |
| **Precision@5** | | 3 / 5 | 0.60 |

**[apuntes M4]** Recall@k = si al menos un documento relevante está en los primeros k (flashcard 05). Un
recall bajo provoca alucinaciones por falta de contexto; una precisión baja mete ruido que confunde al
LLM (flashcard 01). **F1** = media armónica de precisión y recall (flashcard 08).

**[apuntes M7]** Las mismas ideas reaparecen en la observabilidad, dentro de la "tríada de evaluación en
RAG": **Faithfulness** (¿la respuesta sale solo del contexto?), **Answer Relevance** (¿responde la
pregunta?) y **Context Precision** (¿los documentos recuperados eran útiles?). El M7 también usa
**Context Recall**: si la respuesta es mala, mirar primero si el retriever trajo la información, antes de
tocar el prompt.

Con el mismo ranking se puede medir cualquier k. Si el chunk correcto quedó en el puesto 8:
Recall@5 = 0, Recall@10 = 1, Recall@50 = 1. Subir la k sube el recall y suele bajar la precisión.

### nDCG: ¿lo útil está arriba?

**[ampliación]** Recall y Precision ignoran el **orden** dentro del top-k. Estos dos rankings dan
Recall@5 = 1 y Precision@5 = 0.60 los dos:

| Puesto | Ranking A | Ranking B | Valor de un útil en ese puesto: `1 / log2(puesto + 1)` |
|---:|---|---|---:|
| 1 | ✅ | ❌ | 1.00 |
| 2 | ✅ | ❌ | 0.63 |
| 3 | ✅ | ✅ | 0.50 |
| 4 | ❌ | ✅ | 0.43 |
| 5 | ❌ | ✅ | 0.39 |

1. **DCG** = suma de los valores de los útiles. A: 1.00 + 0.63 + 0.50 = 2.13. B: 0.50 + 0.43 + 0.39 = 1.32.
2. **IDCG** = DCG del orden perfecto (útiles en 1, 2, 3) = 2.13.
3. **nDCG = DCG / IDCG.** A = **1.00**, B = **0.62**.

Admite relevancia con grados (2 = responde directo, 1 = relacionado, 0 = no sirve). Es la métrica típica
para evaluar un **reranker**, cuyo trabajo es reordenar. El orden importa porque los LLM atienden más al
principio y al final del contexto (*Lost in the Middle*, que el M3 menciona como riesgo).

### MRR: ¿en qué puesto aparece el primer útil?

**[ampliación]** Por pregunta: `1 / puesto del primer útil` (0 si no aparece). Después se promedia
sobre todas las preguntas. Ejemplo: CORS en el puesto 1 (1.00), JWT en el 2 (0.50), eventos en el 4
(0.25): **MRR = 0.58**.

Solo mira el primer útil. Sirve cuando alcanza con **una** respuesta, como en nuestro golden set, donde
cada pregunta tiene un documento esperado. nDCG mira todos los útiles y sus posiciones.

### Las métricas no tienen orden entre sí

Todas se calculan **a la vez** sobre la misma lista de resultados; no son pasos de un pipeline. Lo que
tiene orden son las **etapas del sistema**, y a cada etapa le corresponden sus métricas:

| Etapa | Métricas | Pregunta |
|---|---|---|
| Recuperación (top_k = 50) | Recall@50 | ¿entró lo útil entre los candidatos? |
| Reranking (top_n = 10) | Precision@10, nDCG@10, MRR | ¿lo que llega al LLM sirve y está arriba? |

### Las cuatro métricas en código

**[ampliación]** Funciones simples, sin librerías. Con los ejemplos de esta guía dan Recall@5 = 1.0,
Precision@5 = 0.6, nDCG@5 = 1.00 (A) y 0.62 (B), y MRR = 0.58 (verificado corriéndolo).

```python
import math


def recall_at_k(ranking, relevantes, k):
    """De todo lo útil que existe, ¿qué parte apareció en los primeros k?"""
    return len(set(ranking[:k]) & relevantes) / len(relevantes)


def precision_at_k(ranking, relevantes, k):
    """De los primeros k resultados, ¿qué parte es útil? Divide siempre por k."""
    return sum(1 for doc in ranking[:k] if doc in relevantes) / k


def ndcg_at_k(ranking, relevantes, k):
    """¿Lo útil quedó arriba? 1.0 = orden perfecto."""
    dcg = sum(1 / math.log2(puesto + 1)
              for puesto, doc in enumerate(ranking[:k], start=1) if doc in relevantes)
    ideales = min(len(relevantes), k)
    idcg = sum(1 / math.log2(puesto + 1) for puesto in range(1, ideales + 1))
    return dcg / idcg


def reciprocal_rank(ranking, relevantes):
    """1 / puesto del primer resultado útil (0 si no aparece). MRR = promedio sobre preguntas."""
    for puesto, doc in enumerate(ranking, start=1):
        if doc in relevantes:
            return 1 / puesto
    return 0.0
```

`ranking` es la lista de ids que devolvió el sistema, en orden; `relevantes` es el conjunto de ids útiles
del golden set.

### Otras métricas que vas a cruzarte

**[ampliación]**

| Métrica | Qué mide | Cuándo sirve |
|---|---|---|
| **Hit Rate@k** | Porcentaje de preguntas con al menos un útil en el top-k | Es el Recall@k "binario" que usamos en la pre-entrega, promediado |
| **MAP** (*Mean Average Precision*) | Promedia la precisión en cada puesto donde aparece un útil | Cuando hay varios útiles por pregunta y el orden importa |
| **Faithfulness, Answer Relevance** | Calidad de la **respuesta** del LLM, no de la búsqueda | Evaluar el RAG completo (M7); se miden con *LLM-as-a-judge* |
