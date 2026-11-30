# Guía de machine learning: Aprendizaje Automático II

Resumen propio de la materia **Aprendizaje Automático II** (ISTEA, 2.º cuatrimestre 2026, docente César
Martínez), armado a partir de las presentaciones y notebooks de las 14 clases. No reemplaza el material de
la cátedra: lo ordena para repasar y lo conecta con los proyectos que hicimos.

> **Qué viene de dónde.** Cada tema indica la clase de donde sale (**[C1]** a **[C14]**). Lo marcado como
> **[ampliación]** es contexto extra que no está en las presentaciones.

| | |
|---|---|
| **Unidades** | Redes neuronales · PLN · Procesamiento de imágenes · Deep learning para imágenes |
| **Evaluación** | 2 TPs en grupo (uno de PLN y uno de visión) y 2 parciales individuales de opción múltiple, conceptuales |
| **TP 1 (PLN)** | [rag-literatura-latinoamericana](https://github.com/javi2481/rag-literatura-latinoamericana): RAG sobre literatura latinoamericana con chunking, FAISS y hit@k |
| **TP 2 (Visión)** | [detector-gorras-yolo11](https://github.com/javi2481/detector-gorras-yolo11): fine-tuning de YOLO11 para detectar gorras |

## Contenido

| Archivo | Clases | Qué cubre |
|---|---|---|
| [01-redes-neuronales.md](01-redes-neuronales.md) | C1–C2 | Perceptrón, backpropagation, MLP, deep learning |
| [02-pln.md](02-pln.md) | C3–C5 | Preprocesamiento, TF-IDF, embeddings, RNN, Transformers, LLM, RAG |
| [03-imagenes-cnn-y-transferencia.md](03-imagenes-cnn-y-transferencia.md) | C6–C8 | Procesamiento digital, CNN, ViT, transfer learning |
| [04-deteccion-segmentacion-generacion.md](04-deteccion-segmentacion-generacion.md) | C9–C11 | YOLO, DETR, U-Net, SAM, GAN, difusión |
| [05-multimodal-sesgo-y-produccion.md](05-multimodal-sesgo-y-produccion.md) | C12–C14 | CLIP, VLMs, equidad, ataques adversariales, MLOps |
| [06-metricas-y-repaso.md](06-metricas-y-repaso.md) | todas | Métricas de la materia, preguntas de repaso, notebooks |

## Mapa de la materia

```mermaid
flowchart TD
    subgraph U1["Redes neuronales"]
        A["Perceptrón<br/>C1"] --> B["MLP y deep learning<br/>C2"]
    end
    subgraph U2["Lenguaje"]
        C["Preprocesamiento<br/>C3"] --> D["BoW · TF-IDF · embeddings<br/>C4"]
        D --> E["RNN · Transformers · LLM · RAG<br/>C5"]
    end
    subgraph U3["Imágenes"]
        F["Procesamiento digital<br/>C6"] --> G["CNN y ViT<br/>C7"]
        G --> H["Transfer learning<br/>C8"]
        H --> I["Detección<br/>C9"]
        H --> J["Segmentación<br/>C10"]
        H --> K["Generación<br/>C11"]
    end
    subgraph U4["Integración"]
        L["Multimodal: CLIP · VLMs<br/>C12"] --> M["Sesgo y robustez<br/>C13"]
        M --> N["Producción · agentes · MLOps<br/>C14"]
    end

    B --> C
    B --> G
    E --> L
    G --> L
    K -.->|"CLIP condiciona<br/>Stable Diffusion"| L

    classDef nn fill:#f3f4f6,stroke:#6b7280,color:#1f2937
    classDef pln fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef vis fill:#dcfce7,stroke:#16a34a,color:#14532d
    classDef int fill:#fce7f3,stroke:#db2777,color:#831843
    class A,B nn
    class C,D,E pln
    class F,G,H,I,J,K vis
    class L,M,N int
```

## Conexiones con AI Engineering

Lo que esta materia explica "por dentro" es lo que en el curso de AI Engineering usamos como herramienta.

| AA II | AI Engineering | Conexión |
|---|---|---|
| Embeddings, Word2Vec, producto punto (C4) | `text-embedding-3-small`, similitud coseno (M3) | mismo concepto: el significado como geometría |
| Tokenización por subpalabras (C3) | contar tokens con `tiktoken` para el chunking (M3) | los modelos cobran y limitan por tokens |
| Transformers, LLM (C5) | clientes de OpenAI/Anthropic, LCEL (M1–M2) | el modelo que hay detrás de la API |
| RAG (C5) | ChromaDB (M3) y Pinecone + híbrido (M4) | de la idea al sistema escalable |
| TF-IDF (C4) | BM25 en el recuperador híbrido (M4) | BM25 es la evolución de TF-IDF |
| Búsqueda semántica con CLIP y Recall@K (C12) | Recall@5 / Precision@5 en `evaluate.py` (M4) | la misma forma de evaluar un retriever |
| Agentes (C14) | LangGraph y multi-agente (M5–M6) | del concepto a la implementación |
| MLOps, monitoreo (C13–C14) | observabilidad con LangSmith / Phoenix (M7) | evaluar en producción, no solo offline |
| Sesgo y robustez (C13) | *human-in-the-loop*, prompt injection (M7) | la IA falla en silencio; hay que medir |

Ver también la [guía de RAG](../guia-rag/README.md).
