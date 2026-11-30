# Pinecone: conceptos, uso y límites

[← Índice de la guía](README.md)

## Pinecone: conceptos básicos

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

## Cómo lo usamos en la pre-entrega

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

## Límites y datos de la documentación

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
