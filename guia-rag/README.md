# Guía de RAG: Pinecone, búsqueda híbrida y evaluación

Guía armada a partir de la pre-entrega 4 ([pre-entrega-4-rag-pinecone](https://github.com/javi2481/pre-entrega-4-rag-pinecone)),
el material de lectura del curso *AI Engineering* (Coderhouse) y la documentación oficial de Pinecone
(revisada el 30/11/2026).

> **Qué viene de dónde.** Cada sección indica su fuente: **[apuntes M3/M4/M7]** es material del curso
> con el módulo donde aparece, **[proyecto]** es lo que hicimos y medimos en la pre-entrega,
> **[docs Pinecone]** sale de la documentación oficial y **[ampliación]** es contenido extra que **no**
> está en el material del curso. Si el profesor pregunta, lo seguro es lo marcado como [apuntes].

## Contenido

| Archivo | Qué cubre |
|---|---|
| [01-pinecone.md](01-pinecone.md) | Conceptos de Pinecone, cómo lo usamos en la pre-entrega 4, límites, modelos y SDK |
| [02-busqueda-hibrida-y-chunking.md](02-busqueda-hibrida-y-chunking.md) | BM25 + embeddings, RRF, chunking y sus errores comunes |
| [03-recuperacion-en-dos-etapas.md](03-recuperacion-en-dos-etapas.md) | top_k vs top_n, re-ranking, bi-encoder vs cross-encoder |
| [04-metricas-de-recuperacion.md](04-metricas-de-recuperacion.md) | Recall@k, Precision@k, nDCG, MRR, en concepto y en código |
| [05-evaluar-la-respuesta.md](05-evaluar-la-respuesta.md) | Faithfulness, LLM como juez, latencia y costo |
| [06-tecnicas-avanzadas.md](06-tecnicas-avanzadas.md) | Filtros, multi-query, HyDE, parent document, re-ranking con Pinecone |
| [glosario.md](glosario.md) | Términos con su fuente |

Para la forma de **trabajar** (golden set, experimentos, evaluación en CI) ver la convención
[guias/evaluacion-ia.md](../guias/evaluacion-ia.md).

## Qué está en el curso y qué no

| Tema | ¿En el material del curso? |
|---|---|
| Precision, Recall, Recall@k, F1 | ✅ M4 (flashcards) |
| RRF, BM25 + embeddings, cross-encoder, re-ranking | ✅ M4 (flashcards) |
| Chunking 500–800 tokens, validar con `tiktoken`, limpiar antes | ✅ M3 y M4 |
| `top_k` de 3 a 5 hacia el LLM, *Lost in the Middle* | ✅ M3 (pre-entrega 3) |
| Context Precision / Recall, Faithfulness | ✅ M7 |
| Parent Document Retrieval, Small-to-Big | ✅ Análisis profundo |
| nDCG, MRR | ❌ ampliación |
| Bi-encoder (el nombre) | ❌ ampliación |
| top_k y top_n como dos parámetros separados | ❌ ampliación |
| Límites, modelos y SDK de Pinecone | ❌ documentación de Pinecone |
| Hit Rate, MAP | ❌ ampliación |
| Técnicas avanzadas (salvo filtros y re-ranking) | ❌ ampliación |

## Pendientes para después de la corrección

Decidimos no tocar la pre-entrega hasta la corrección del profesor. Candidatos, en orden de impacto:

1. Contar tokens con `cl100k_base` y subir los chunks a ~700.
2. Cortar por títulos de Markdown y limpiar los anclajes `{ #... }`.
3. Borrar por `doc_id` antes de subir, para no dejar chunks viejos.
4. Ampliar el golden set de 5 a 20 o 30 preguntas (con 5, cada una pesa un 20%).
5. Sumar reranking con `bge-reranker-v2-m3`: traer ~40 candidatos fusionados y quedarse con 5.
   Medir Recall@40 para la recuperación y Precision@5 / nDCG@5 / MRR para el resultado final.
6. Reemplazar las directivas `{* ... *}` por el código real de `docs_src/`.

## Links

**Documentación de Pinecone**
- [Límites de la base](https://docs.pinecone.io/reference/api/database-limits)
- [Búsqueda híbrida](https://docs.pinecone.io/guides/search/hybrid-search) · [RRF](https://docs.pinecone.io/guides/search/reciprocal-rank-fusion) · [Reranking](https://docs.pinecone.io/guides/search/rerank-results)
- [Filtros por metadata](https://docs.pinecone.io/guides/search/filter-by-metadata) · [Chunks de documentos](https://docs.pinecone.io/guides/data/manage-document-chunks) · [Namespaces](https://docs.pinecone.io/guides/data/manage-namespaces)
- [Modelos](https://docs.pinecone.io/models/overview) · [SDK de Python](https://docs.pinecone.io/reference/sdks/python/overview) · [Integración con LangChain](https://docs.pinecone.io/integrations/langchain)

**Notebooks oficiales**
- [Cascading retrieval](https://colab.research.google.com/github/pinecone-io/examples/blob/master/docs/cascading-retrieval.ipynb): semántica + léxica + reranking con `bge-reranker-v2-m3`. Lo más parecido a la pre-entrega.
- [Reranking search results](https://colab.research.google.com/github/pinecone-io/examples/blob/master/docs/pinecone-reranker.ipynb): reranking solo.
- [RAG with LangChain and OpenAI](https://colab.research.google.com/github/pinecone-io/examples/blob/master/docs/langchain-retrieval-augmentation.ipynb): el mismo stack que usamos.
