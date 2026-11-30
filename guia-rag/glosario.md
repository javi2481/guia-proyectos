# Glosario de RAG

[← Índice de la guía](README.md)

## Glosario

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
