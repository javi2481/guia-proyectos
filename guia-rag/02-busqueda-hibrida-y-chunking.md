# Búsqueda híbrida y chunking

[← Índice de la guía](README.md)

## Búsqueda híbrida y RRF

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

## Chunking: lo que hicimos y lo que mejoraríamos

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
