# Módulo 4: Pinecone, búsqueda híbrida y métricas de recuperación

Guía armada a partir de la pre-entrega 4 ([pre-entrega-4-rag-pinecone](https://github.com/javi2481/pre-entrega-4-rag-pinecone)),
el material de lectura del curso *AI Engineering* (Coderhouse) y la documentación oficial de Pinecone
(revisada el 30/11/2026).

> **Qué viene de dónde.** Cada sección indica su fuente: **[apuntes M3/M4/M7]** es material del curso
> con el módulo donde aparece, **[proyecto]** es lo que hicimos y medimos en la pre-entrega,
> **[docs Pinecone]** sale de la documentación oficial y **[ampliación]** es contenido extra que **no**
> está en el material del curso. Si el profesor pregunta, lo seguro es lo marcado como [apuntes].

## Contenido

1. [Pinecone: conceptos básicos](#1-pinecone-conceptos-básicos)
2. [Cómo lo usamos en la pre-entrega](#2-cómo-lo-usamos-en-la-pre-entrega)
3. [Límites y datos de la documentación](#3-límites-y-datos-de-la-documentación)
4. [Búsqueda híbrida y RRF](#4-búsqueda-híbrida-y-rrf)
5. [Chunking: lo que hicimos y lo que mejoraríamos](#5-chunking-lo-que-hicimos-y-lo-que-mejoraríamos)
6. [Recuperación en dos etapas: top_k, top_n y reranking](#6-recuperación-en-dos-etapas-top_k-top_n-y-reranking)
7. [Métricas de recuperación](#7-métricas-de-recuperación)
8. [Técnicas de RAG avanzado](#8-técnicas-de-rag-avanzado)
9. [Pendientes para después de la corrección](#9-pendientes-para-después-de-la-corrección)
10. [Glosario](#10-glosario)
11. [Links](#11-links)

## 1. Pinecone: conceptos básicos

**[apuntes M4]** Pinecone es una base de datos vectorial en la nube. Frente a una base local como ChromaDB
(pre-entrega 3), aporta escalabilidad, persistencia administrada y alta disponibilidad.

| Concepto | Qué es |
|---|---|
| **Serverless** | No se administran servidores; se paga por uso y el almacenamiento escala solo |
| **Índice** | El contenedor de los vectores. Define la **dimensión** (tiene que coincidir con el modelo de embeddings) y la **métrica** (coseno, producto punto o euclidiana) |
| **Namespace** | Una partición lógica dentro del índice. Sirve para separar clientes (multi-tenancy) o entornos (dev, prod) |
| **Metadatos** | JSON guardado junto a cada vector; permite filtrar en la búsqueda (`$eq`, `$in`, etc.) |
| **Upsert** | Insertar o actualizar vectores. Si el id ya existe, se pisa el registro completo |

**[apuntes M3/M4]** Errores comunes:
- **Mismatch de dimensiones:** subir vectores de 1536 a un índice de 768 da error.
- **No usar namespaces:** mezcla datos y vuelve la búsqueda ruidosa.
- **Métrica equivocada:** usar euclidiana con embeddings entrenados para coseno.
- **Schema drift:** que un proceso guarde `fecha` y otro `date`; los filtros dejan de funcionar.
- **Mezclar modelos de embeddings (M3):** indexar con un modelo y consultar con otro da resultados
  aleatorios; viven en espacios vectoriales distintos.
- **Ids no deterministas (M3):** con ids aleatorios no se puede actualizar; conviene usar ids
  estructurados o hashes del contenido.

**[apuntes M4]** Buenas prácticas de ingesta: subir en **lotes de 100 a 200 vectores** y guardar el **texto
original en la metadata**, así no hace falta consultar otra base para mostrar el resultado.

**[apuntes M3]** Métricas de similitud: **coseno** (mide la dirección, ignora la longitud; es el estándar
en RAG), **euclidiana** (sensible a la magnitud) y **producto punto** (común en recomendación). Con modelos
de OpenAI, coseno es casi siempre la elección correcta.

## 2. Cómo lo usamos en la pre-entrega

**[proyecto]**

```mermaid
flowchart LR
    A[("25 páginas<br/>FastAPI .md")] --> B["Chunks<br/>RecursiveCharacterTextSplitter"]
    B --> C["Embeddings<br/>text-embedding-3-small"]
    C --> D[("Pinecone Serverless<br/>namespace fastapi-docs")]
    D --> E["RAGSystem<br/>BM25 + Pinecone + RRF"]
    E --> F["evaluate.py<br/>Recall@5 · Precision@5"]
```

| Pieza | Qué usamos |
|---|---|
| Índice | `rag-fastapi-docs`, Serverless en AWS `us-east-1`, 1536 dimensiones, `cosine` |
| SDK directo (`pinecone` 7.3.0) | `has_index`, `create_index`, `describe_index`, `describe_index_stats` |
| LangChain (`langchain-pinecone`) | `PineconeVectorStore.add_documents` para subir; `.as_retriever(k=5)` para buscar |
| Datos | 153 vectores en lotes de 100, ids fijos (`tutorial/cors#2`) para no duplicar |
| Metadata | `text`, `doc_id`, `source`, `category`, `page` |
| Resultado | Recall@5 = 1.00 · Precision@5 = 0.84 |

**Lo que no usamos:** filtros por metadata al buscar, reranking ni el híbrido nativo de Pinecone.

## 3. Límites y datos de la documentación

**[docs Pinecone]**

| Límite | Valor | Nuestro proyecto |
|---|---|---|
| Metadata por vector | 40 KB | 2–3 KB ✅ |
| Upsert por request | 1.000 vectores o 2 MB | 100 ✅ |
| Largo de un id | 512 caracteres | ✅ |
| Fetch / delete por request | 1.000 ids | — |
| Plan gratuito (Starter) | 5 índices, 2 GB, 100 namespaces por índice, **solo AWS `us-east-1`** | ✅ |

- **Consistencia eventual:** una lectura justo después de escribir puede no ver los datos nuevos.
- **Chunks viejos:** el upsert solo pisa los ids que se vuelven a subir. Si un documento se achica, sus
  últimos chunks quedan. La receta es borrar por filtro (`doc_id`) y después volver a subir.
- **Documents API:** para proyectos nuevos de texto, Pinecone recomienda esta API, con BM25 en el servidor
  (`full_text_search`) y embeddings generados por Pinecone. Nosotros usamos la API clásica de vectores
  (*legacy*), que sigue funcionando.
- **SDK:** la última versión es `pinecone` 10.3.0, pero `langchain-pinecone` 0.2.13 exige `pinecone<8`.
  Mientras usemos `PineconeVectorStore`, nos quedamos en 7.x.

**Modelos alojados en Pinecone** (los que importan para el plan gratuito):

| Modelo | Tipo | Máx. tokens | Plan |
|---|---|---:|---|
| `text-embedding-3-small` | dense | 8192 | Starter |
| `llama-text-embed-v2` | dense | 2048 | Starter |
| `pinecone-sparse-english-v0` | sparse (léxico) | 2048 | Starter |
| `bge-reranker-v2-m3` | reranker | 1024 | Starter |
| `cohere-rerank-4-fast` | reranker | 4096 | Standard (pago) |
| `pinecone-rerank-v0` | reranker | 512 | **deprecado** |

## 4. Búsqueda híbrida y RRF

**[apuntes M4, flashcard 02]** Los embeddings capturan el **significado** (sinónimos, otro idioma), pero a veces no
distinguen nombres exactos. BM25 busca **palabras exactas** y les da más peso a las raras, ideal para
nombres técnicos y códigos de error. La búsqueda híbrida combina los dos.

**[apuntes M4, flashcards 03 y 06]** Para combinar los resultados se usa **RRF** (*Reciprocal Rank Fusion*):
usa la **posición** de cada documento, no el puntaje. El error típico es sumar directamente el score de
BM25 (por ejemplo 20) con la similitud coseno (0.8): están en escalas distintas.
**[docs Pinecone]** La fórmula: cada documento suma `1 / (k + puesto)` en cada lista, con `k = 60`.

**[proyecto]** Lo que aprendimos midiendo:

| Recuperador | Precision@5 con el tokenizador por defecto | Con nuestro tokenizador |
|---|---:|---:|
| BM25 | 0.52 | 0.76 |
| Pinecone | 0.84 | 0.84 |
| Híbrido | 0.76 | 0.84 |

- El tokenizador por defecto de `BM25Retriever` separa solo por espacios: `` `CORSMiddleware` `` (con
  backticks) y `CORSMiddleware` eran palabras distintas. Lo arreglamos pasando a minúsculas y separando
  por palabras (`re.findall(r"\w+", text.lower())`).
- **Combinar no garantiza mejorar:** con BM25 funcionando mal, el híbrido daba **peor** que Pinecone solo.
- Con 5 preguntas, el híbrido **iguala** a Pinecone, no lo supera.

## 5. Chunking: lo que hicimos y lo que mejoraríamos

**[apuntes M3/M4]** Chunks muy chicos pierden contexto; muy grandes diluyen el embedding. El rango
recomendado es de **500 a 800 tokens** (M4); la pre-entrega 3 pedía mínimo 500 con 50 de overlap.
El M3 agrega dos reglas que nos tocan directo:
- **Limpiar antes de partir:** encabezados repetidos, saltos múltiples y "metadatos basura" meten ruido en
  el embedding ("basura entra, basura sale").
- **Medir en tokens con un tokenizador real** (`tiktoken`), no en caracteres.

**[proyecto]** Usamos `RecursiveCharacterTextSplitter.from_tiktoken_encoder(chunk_size=600, chunk_overlap=80)`,
que corta por párrafo, después por línea, después por espacio. No hubo parseo: los `.md` se leyeron como
texto plano.

Revisándolo encontramos tres problemas, y los tres son justamente lo que advierte el M3:
1. **No hay código en el corpus.** La documentación de FastAPI referencia el código con directivas
   `{* ../../docs_src/... *}` (162 en total). En Pinecone quedó la referencia, no el código.
2. **Chunks más chicos de lo previsto.** `from_tiktoken_encoder` cuenta tokens con `gpt2` por defecto,
   no con `cl100k_base`, que es el del modelo de embeddings. Medidos bien: de 64 a 535 tokens, con un
   promedio de 428, por debajo del rango 500–800.
3. **Cortes que no respetan títulos.** Los separadores por defecto no conocen los `##` de Markdown, y
   quedan restos de mkdocs como `{ #html-response }`.

Mejoras posibles: pasar `encoding_name="cl100k_base"` con chunks de ~700; usar los separadores de
`Language.MARKDOWN` y limpiar los anclajes; reemplazar las directivas por el código real.

**[apuntes, Análisis profundo]** Estrategias más avanzadas para no perder contexto: *Parent Document
Retrieval* y *Small-to-Big chunks* (buscar con fragmentos chicos y entregar al LLM el bloque más grande
que los contiene).

## 6. Recuperación en dos etapas: top_k, top_n y reranking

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

## 7. Métricas de recuperación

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

### Resumen: qué está en el curso y qué no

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
| Técnicas de la sección 8 (salvo filtros y re-ranking) | ❌ ampliación |

## 8. Técnicas de RAG avanzado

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

## 9. Pendientes para después de la corrección

Decidimos no tocar la pre-entrega hasta la corrección del profesor. Candidatos, en orden de impacto:

1. Contar tokens con `cl100k_base` y subir los chunks a ~700.
2. Cortar por títulos de Markdown y limpiar los anclajes `{ #... }`.
3. Borrar por `doc_id` antes de subir, para no dejar chunks viejos.
4. Ampliar el golden set de 5 a 20 o 30 preguntas (con 5, cada una pesa un 20%).
5. Sumar reranking con `bge-reranker-v2-m3`: traer ~40 candidatos fusionados y quedarse con 5.
   Medir Recall@40 para la recuperación y Precision@5 / nDCG@5 / MRR para el resultado final.
6. Reemplazar las directivas `{* ... *}` por el código real de `docs_src/`.

## 10. Glosario

| Término | Qué significa | Fuente |
|---|---|---|
| **Embedding** | Vector de números que representa el significado de un texto | [apuntes M3] |
| **Similitud coseno** | Compara la dirección de dos vectores; el estándar en RAG | [apuntes M3] |
| **Chunk** | Cada fragmento en que se parte un documento | [apuntes M3] |
| **Overlap** | Tokens que se repiten entre un chunk y el siguiente | [apuntes M3] |
| **Índice** | Contenedor de vectores en Pinecone; define dimensión y métrica | [apuntes M4] |
| **Namespace** | Partición lógica dentro de un índice | [apuntes M4] |
| **Upsert** | Insertar o actualizar: si el id existe, lo pisa | [apuntes M3/M4] |
| **Schema drift** | Que los campos de metadata cambien de nombre entre procesos | [apuntes M4] |
| **BM25** | Búsqueda por palabras exactas, con más peso a las raras | [apuntes M4] |
| **Búsqueda híbrida** | Combinar BM25 y embeddings | [apuntes M4] |
| **RRF** | Fusionar rankings por posición, no por puntaje | [apuntes M4] |
| **Cross-encoder** | Modelo que lee pregunta y chunk juntos; preciso y lento | [apuntes M4] |
| **Bi-encoder** | Modelo que vectoriza pregunta y chunk por separado; rápido y aproximado | [ampliación] |
| **Re-ranking** | Segunda etapa que reordena los candidatos | [apuntes M4] |
| **top_k / top_n** | Candidatos que trae la búsqueda / resultados que quedan tras el re-ranking | [ampliación] |
| **Golden set** | Preguntas de prueba con la respuesta correcta conocida | [apuntes M4] |
| **Recall@k** | ¿Apareció lo útil entre los primeros k? | [apuntes M4] |
| **Precision@k** | De los primeros k, ¿qué parte sirve? | [apuntes M4] |
| **F1** | Media armónica de precision y recall | [apuntes M4] |
| **nDCG@k** | ¿Lo útil quedó arriba? Premia el orden | [ampliación] |
| **MRR** | Promedio de 1 / puesto del primer útil | [ampliación] |
| **Lost in the Middle** | Los LLM atienden menos al centro de un contexto largo | [apuntes M3] |
| **Faithfulness** | ¿La respuesta sale solo del contexto recuperado? | [apuntes M7] |
| **Context Recall / Precision** | ¿El retriever trajo lo necesario? / ¿lo que trajo era útil? | [apuntes M7] |

## 11. Links

**Documentación de Pinecone**
- [Límites de la base](https://docs.pinecone.io/reference/api/database-limits)
- [Búsqueda híbrida](https://docs.pinecone.io/guides/search/hybrid-search) · [RRF](https://docs.pinecone.io/guides/search/reciprocal-rank-fusion) · [Reranking](https://docs.pinecone.io/guides/search/rerank-results)
- [Filtros por metadata](https://docs.pinecone.io/guides/search/filter-by-metadata) · [Chunks de documentos](https://docs.pinecone.io/guides/data/manage-document-chunks) · [Namespaces](https://docs.pinecone.io/guides/data/manage-namespaces)
- [Modelos](https://docs.pinecone.io/models/overview) · [SDK de Python](https://docs.pinecone.io/reference/sdks/python/overview) · [Integración con LangChain](https://docs.pinecone.io/integrations/langchain)

**Notebooks oficiales**
- [Cascading retrieval](https://colab.research.google.com/github/pinecone-io/examples/blob/master/docs/cascading-retrieval.ipynb): semántica + léxica + reranking con `bge-reranker-v2-m3`. Lo más parecido a la pre-entrega.
- [Reranking search results](https://colab.research.google.com/github/pinecone-io/examples/blob/master/docs/pinecone-reranker.ipynb): reranking solo.
- [RAG with LangChain and OpenAI](https://colab.research.google.com/github/pinecone-io/examples/blob/master/docs/langchain-retrieval-augmentation.ipynb): el mismo stack que usamos.
