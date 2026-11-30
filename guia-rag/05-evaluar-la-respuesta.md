# Evaluar la respuesta, no solo la búsqueda

[← Índice de la guía](README.md)

Las métricas de [04-metricas-de-recuperacion.md](04-metricas-de-recuperacion.md) dicen si el retriever trajo
los documentos correctos. No dicen si el LLM respondió bien con ellos. Un RAG puede tener Recall@5 = 1.00 y
aun así alucinar, ignorar el contexto o no responder lo que se preguntó.

```mermaid
flowchart LR
    Q(["Pregunta"]) --> R["Retriever"]
    R --> C[/"Contexto"/]
    C --> L["LLM"]
    Q --> L
    L --> A[/"Respuesta"/]

    R -.- M1["Context Recall<br/>Context Precision<br/>Recall@k · Precision@k"]
    A -.- M2["Faithfulness<br/>Answer Relevance"]

    classDef ret fill:#fef3c7,stroke:#d97706,color:#78350f
    classDef gen fill:#fce7f3,stroke:#db2777,color:#831843
    class R,C,M1 ret
    class L,A,M2 gen
```

## La tríada de evaluación en RAG

**[apuntes M7]**

| Métrica | Pregunta que responde | Qué falla si da bajo |
|---|---|---|
| **Faithfulness** (fidelidad) | ¿La respuesta sale **solo** del contexto recuperado? | El LLM alucina o usa conocimiento propio, aunque la respuesta sea correcta en el mundo real |
| **Answer Relevance** | ¿La respuesta aborda la pregunta? | Responde otra cosa o se va por las ramas |
| **Context Precision** | ¿Los documentos recuperados eran útiles? | Ruido en el contexto |

**[apuntes M7]** El M7 suma **Context Recall**: ¿el retriever trajo lo necesario? Si una respuesta es mala, mirar
primero ese número. Optimizar el prompt cuando el problema es la búsqueda es optimizar el componente equivocado.

## Cómo se miden: LLM como juez

**[apuntes M7]** La tríada se mide con **evaluadores basados en LLM** (*LLM-as-a-judge*): otro modelo lee la
pregunta, el contexto y la respuesta, y puntúa. El M7 advierte que tienen sesgos propios: son señales de alerta,
no verdades absolutas, y no reemplazan los tests de la lógica determinística.

**[ampliación]** Reglas para que el juez sea confiable:

1. **Calibrarlo contra personas:** puntuar a mano 20 o 30 respuestas y comparar con el juez. Si no coinciden,
   el juez no sirve todavía.
2. **Preguntas binarias con criterio escrito**, no "puntuá del 1 al 10". Ejemplo: "¿Cada afirmación de la
   respuesta aparece en el contexto? Sí / No".
3. **Conocer sus sesgos:** prefiere respuestas largas, la primera opción cuando compara dos, y las respuestas
   de su propia familia de modelos.
4. **Fijar el modelo juez y su prompt**, versionados, igual que el golden set. Si cambia el juez, cambian los
   números.
5. Herramientas que lo traen armado: **RAGAS**, **Arize Phoenix** y **LangSmith** (estos dos últimos, del M7).

## La pregunta trampa

**[apuntes M3]** La pre-entrega 3 pedía probar una pregunta **cuya respuesta no está en los documentos** y
verificar que el sistema responda "No lo sé". Es la forma más barata de medir fidelidad: si el sistema inventa
ahí, va a inventar en otros lados.

**[ampliación]** En el golden set conviene tener siempre un grupo de preguntas fuera de alcance (10 a 20 %) y
medir la tasa de "no sé" correcta.

## Métricas operativas

**[apuntes M7]**

| Métrica | Qué mide | Por qué importa |
|---|---|---|
| **Latencia p50** | la mediana del tiempo de respuesta | la experiencia típica |
| **Latencia p95 / p99** | el tiempo que sufre el 5 % / 1 % más lento | el promedio esconde a los usuarios que esperan 45 segundos |
| **Costo por consulta** | tokens de entrada y salida × precio | detecta qué consulta o usuario consume el presupuesto |
| **Time to First Token** | cuánto tarda en aparecer el primer token | la percepción de velocidad con streaming (M1) |

**[ampliación]** Costo aproximado de una consulta RAG:

```text
costo = embedding de la pregunta
      + (tokens del prompt + tokens de los k chunks) × precio de entrada del LLM
      + tokens de la respuesta × precio de salida del LLM
      (+ re-ranking, si se usa)
```

Con k = 5 chunks de ~500 tokens, el contexto suma unos 2.500 tokens por consulta: el número de chunks que se
pasan al LLM es la palanca principal del costo. Los precios cambian; consultarlos siempre en la página del
proveedor.

## El límite de BM25 en memoria

**[proyecto]** En la pre-entrega 4, `BM25Retriever` arma su índice en memoria al iniciar, con todos los chunks.

- Con 153 chunks tarda milisegundos. Con un millón de chunks ocupa mucha memoria, el arranque se vuelve lento y
  cada proceso arma su propia copia.
- Si se agregan documentos a Pinecone, el índice BM25 no se entera hasta que se reinicia: los dos lados se
  desincronizan.

**[docs Pinecone]** Cuando eso pasa, la alternativa es mover la parte léxica al servidor: vectores *sparse*
(por ejemplo `pinecone-sparse-english-v0`) o la *Documents API* con `full_text_search`. Así la búsqueda
léxica y la vectorial viven en el mismo lugar y escalan juntas.
