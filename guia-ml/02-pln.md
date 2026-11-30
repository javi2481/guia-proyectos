# Procesamiento del lenguaje natural (C3–C5)

[← Índice de la guía](README.md)

### Conceptos y preprocesamiento [C3]
- **NLU** (entender) y **NLG** (generar). Historia: reglas (1950–1990) → estadística (1990) → redes
  neuronales y LLM.
- **Tareas:** NER, extracción de información, modelado de temas, análisis de sentimiento, generación,
  resumen, traducción, preguntas y respuestas.
- **Niveles del lenguaje:** fonología, morfología, sintaxis, semántica y pragmática.
- **Preprocesamiento:** normalización (minúsculas, siglas, contracciones, números), manejo de emoticones,
  limpieza (puntuación, *stop words*, ortografía, espacios).
- **Procesamiento clásico:**

| Técnica | Qué hace | Ejemplo |
|---|---|---|
| Tokenización | parte el texto en tokens (palabras, frases, caracteres) | "New York", "U.S.A." son difíciles |
| Lematización | lleva a la forma base con reglas lingüísticas (más precisa) | "corriendo" → "correr" |
| Radicalización (*stemming*) | recorta a la raíz (más rápida, menos exacta) | "jugando" → "jug" |
| POS tagging | etiqueta la categoría gramatical | "banco" sustantivo o verbo |
| NER | encuentra entidades (personas, lugares, organizaciones) | "Apple" empresa o fruta |
| Tokenización por subpalabras | BPE, WordPiece: maneja palabras desconocidas | la usan BERT y GPT |

- **Desafíos:** ambigüedad (léxica, sintáctica, semántica), variabilidad (dialectos, jergas), escasez y
  costo de datos etiquetados, **sesgo** en los modelos.
- **Herramientas:** NLTK, spaCy, Apache OpenNLP, Gensim.

### Modelos estadísticos y representaciones vectoriales [C4]

| Modelo | Idea | Limitación |
|---|---|---|
| **N-gramas** | predice la próxima palabra con las N−1 anteriores | no captura dependencias largas; explosión combinatoria |
| **Bag of Words** | vector de frecuencias; ignora el orden | pierde contexto y semántica |
| **TF-IDF** | frecuencia en el documento × rareza en la colección | sigue sin entender significado |
| **Topic modeling** (LDA, LSA) | descubre temas latentes agrupando palabras que aparecen juntas | temas a interpretar a mano |

**Embeddings:** cada palabra es un vector en un espacio continuo, donde la distancia refleja el significado.
Permiten analogías con operaciones vectoriales: *rey − hombre + mujer ≈ reina*.

| Modelo | Idea | Fuerte en |
|---|---|---|
| **Word2Vec** (Google, 2013) | el significado está dado por el contexto. **CBOW** predice la palabra desde el contexto; **Skip-gram** predice el contexto desde la palabra | rápido; Skip-gram mejor con pocos datos y palabras raras |
| **GloVe** (Stanford, 2014) | matriz de co-ocurrencia global | relaciones globales |
| **FastText** (Facebook, 2016) | usa subpalabras | morfología rica y palabras fuera del vocabulario (formato `.bin`) |

### Redes neuronales en PLN, LLM y RAG [C5]
- **RNN:** estado oculto `h` que pasa de un paso al siguiente. Configuraciones: secuencia→secuencia,
  secuencia→vector (clasificación), vector→secuencia (generación), encoder-decoder (traducción).
  Problema: **memoria de corto plazo**.
- **LSTM:** agrega un estado de largo plazo `c` y compuertas *forget*, *input* y *output*.
  **GRU:** versión simplificada (sin compuerta de salida).
- **Transformers** (Google Brain, 2017): **codificación posicional**, **atención** (cada palabra mira a
  todas las demás) y **procesamiento en paralelo** en GPU. Bloques: embedding, positional encoding,
  multi-head self-attention, feed-forward, *add & norm*, capas de encoder y capa de salida.

| Familia | Modelos | Para qué |
|---|---|---|
| Solo encoder | BERT, RoBERTa, DistilBERT | clasificación, sentimiento |
| Solo decoder | GPT-2 … GPT-5, LLaMA, Gemini, Claude | generación de texto |
| Encoder-decoder | BART, T5, mT5 | traducción, resumen, corrección |

- **RAG:** combina un modelo generativo con un sistema de recuperación de información, para responder
  con datos actualizados o de un dominio específico.
- **Otras innovaciones:** multimodalidad (CLIP, DALL-E), modelos ajustados con instrucciones, **LoRA**
  para fine-tuning eficiente, modelos de bajo recurso, generación de código.
- **Métricas de generación:** BLEU, ROUGE, METEOR y TER (ver la [tabla de métricas](06-metricas-y-repaso.md#métricas-de-toda-la-materia)).
