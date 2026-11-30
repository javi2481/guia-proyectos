# Técnicas de RAG avanzado

[← Índice de la guía](README.md)

## Técnicas de RAG avanzado

Un mapa de las palancas para mejorar un RAG, en qué etapa actúa cada una y qué métrica debería mover.

```mermaid
flowchart LR
    Q(["Pregunta"]) --> A["Antes de buscar<br/>reescribir · multi-query · HyDE"]
    A --> B["Búsqueda<br/>híbrida · filtros por metadata"]
    B --> C["Después de buscar<br/>re-ranking · compresión"]
    C --> D["Contexto al LLM<br/>3 a 5 chunks · orden"]
    I[("Ingesta<br/>chunking · limpieza ·<br/>parent document")] -.-> B

    classDef pre fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef busq fill:#fef3c7,stroke:#d97706,color:#78350f
    classDef post fill:#dcfce7,stroke:#16a34a,color:#14532d
    classDef ing fill:#f3f4f6,stroke:#6b7280,color:#1f2937

    class Q,A pre
    class B busq
    class C,D post
    class I ing
```

| Técnica | Etapa | Qué resuelve | Mueve sobre todo | Fuente |
|---|---|---|---|---|
| **Filtros por metadata** | búsqueda | Que "factura de Amazon" no traiga "factura de Azure"; multi-tenancy | Precision | [apuntes M4] |
| **Búsqueda híbrida (BM25 + vectores)** | búsqueda | Nombres técnicos exactos que el embedding no distingue | Recall | [apuntes M4] |
| **Re-ranking (cross-encoder)** | después | El orden aproximado del bi-encoder | Precision, nDCG | [apuntes M4] |
| **Parent Document / Small-to-Big** | ingesta | Buscar con precisión sin perder el contexto completo | Recall | [apuntes, Análisis profundo] |
| **Multi-query** | antes | Preguntas que comparan varias cosas: una búsqueda por cada una | Recall | [ampliación] (lo usamos en la pre-entrega 3) |
| **Reescritura de la pregunta** | antes | Preguntas vagas o con contexto de la conversación ("¿y el otro?") | Recall | [ampliación] |
| **HyDE** (*Hypothetical Document Embeddings*) | antes | El LLM escribe una respuesta hipotética y se busca con ella, que se parece más a los documentos que la pregunta | Recall | [ampliación] |
| **Compresión del contexto** | después | Recortar de cada chunk solo las oraciones útiles antes de pasarlas al LLM | Precision | [ampliación] |
| **Híbrido nativo de Pinecone** (dense + sparse) | búsqueda | Hacer BM25/léxico en el servidor en vez de en memoria | Recall | [docs Pinecone] |

**Regla para elegir:** primero medir qué falla. Si el documento correcto no aparece en el top-k, el problema
es de **recall** (chunking, híbrido, multi-query). Si aparece pero rodeado de ruido o abajo, es de
**precision u orden** (filtros, re-ranking). Es la misma idea del Context Recall del M7: no tocar el prompt
si el retriever no trajo la información.

### Re-ranking con Pinecone, en código

**[docs Pinecone]** Firma verificada en el SDK `pinecone` 7.3.0. Con el plan gratuito, el modelo disponible
es `bge-reranker-v2-m3` (máx. 1024 tokens por par pregunta + chunk).

```python
from pinecone import Pinecone

pc = Pinecone(api_key="...")

# 1. Etapa 1: traer muchos candidatos (top_k alto)
candidatos = rag.retriever.invoke(pregunta)  # por ejemplo 40, fusionados por RRF

# 2. Etapa 2: reordenar con el cross-encoder y quedarse con pocos (top_n bajo)
resultado = pc.inference.rerank(
    model="bge-reranker-v2-m3",
    query=pregunta,
    documents=[{"id": d.metadata["doc_id"], "text": d.page_content} for d in candidatos],
    rank_fields=["text"],
    top_n=5,
    return_documents=True,
)
for fila in resultado.data:
    print(fila.score, fila.document["id"])
```
