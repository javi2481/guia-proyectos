# Recuperación en dos etapas: top_k, top_n y re-ranking

[← Índice de la guía](README.md)

## Recuperación en dos etapas: top_k, top_n y reranking

**[apuntes M4, flashcard 04]** El **re-ranking** es una segunda etapa: un modelo más pesado (cross-encoder)
reordena el subconjunto (top-k) que devolvió la primera búsqueda. El "Análisis profundo" menciona los
re-rankers de Cohere como ejemplo.

**[apuntes M3]** Cuántos chunks pasarle al LLM: **entre 3 y 5**. Pasar 50 causa errores de límite de tokens o
degradación de la atención (*Lost in the Middle*).

**[ampliación]** Separar las dos cifras en **dos parámetros distintos**:

```text
Pregunta
   │
   ▼
Etapa 1: recuperación (rápida)  → top_k = 50 candidatos   (bi-encoder: Pinecone)
   ▼
Etapa 2: reranking (precisa)    → top_n = 10 finales      (cross-encoder: reranker)
   ▼
LLM recibe los 10 mejores
```

| Parámetro | Qué controla | Si lo subís | Si lo bajás |
|---|---|---|---|
| **top_k** | cuántos candidatos traés | más recall | más rápido, pero podés perder la respuesta |
| **top_n** | con cuántos te quedás | más contexto, más ruido | contexto limpio, riesgo de perder info |

- **Regla clave:** el reranker solo reordena lo que trajo la etapa 1. Si el chunk correcto quedó en el
  puesto 60 con `top_k = 50`, nada lo rescata. **El top_k es el techo del sistema.**
- Valores de partida típicos: traer de 20 a 100 y quedarse con 3 a 5 (el rango del M3). Se ajustan midiendo.
- En Pinecone: `top_k` en la búsqueda y `top_n` en `pc.inference.rerank(..., top_n=10, rank_fields=["text"])`.
  El reranker lee el **texto** de cada chunk, otra razón para guardarlo en la metadata.

**Bi-encoder vs cross-encoder** (**[apuntes M4]** el cross-encoder, flashcard 07; **[ampliación]** el nombre bi-encoder):

| | Bi-encoder (embeddings) | Cross-encoder (reranker) |
|---|---|---|
| Cómo compara | pregunta y chunk se vectorizan **por separado** y se comparan | lee **pregunta + chunk juntos** |
| Precálculo | los vectores de los chunks se calculan una vez, en la ingesta | nada; una pasada por cada par |
| Velocidad | milisegundos sobre millones | lento: sirve para decenas o cientos |
| Rol | etapa 1: no perder nada (recall) | etapa 2: ordenar bien (precisión) |

Analogía: RRHH filtra 1.000 CVs y se queda con 50 (bi-encoder, no tiene que perder al mejor); el gerente
entrevista a esos 50 y elige 10 (cross-encoder, los 10 tienen que ser buenos).
