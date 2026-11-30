# Aprendizaje Automático II: guía de la materia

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

1. [Mapa de la materia](#mapa-de-la-materia)
2. [Unidad 1: Redes neuronales (C1–C2)](#unidad-1-redes-neuronales-c1c2)
3. [Unidad 2: Procesamiento del lenguaje natural (C3–C5)](#unidad-2-procesamiento-del-lenguaje-natural-c3c5)
4. [Unidad 3: Procesamiento digital de imágenes (C6)](#unidad-3-procesamiento-digital-de-imágenes-c6)
5. [Unidad 4: Deep learning para imágenes (C7–C11)](#unidad-4-deep-learning-para-imágenes-c7c11)
6. [Modelos multimodales (C12)](#modelos-multimodales-c12)
7. [Sesgo, equidad y robustez (C13)](#sesgo-equidad-y-robustez-c13)
8. [Del modelado al mundo real (C14)](#del-modelado-al-mundo-real-c14)
9. [Métricas de toda la materia](#métricas-de-toda-la-materia)
10. [Conexiones con AI Engineering](#conexiones-con-ai-engineering)
11. [Preguntas de repaso](#preguntas-de-repaso)
12. [Notebooks por clase](#notebooks-por-clase)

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

## Unidad 1: Redes neuronales (C1–C2)

### Perceptrón simple [C1]
- **Entradas** `x`, **pesos** `w` y un **umbral**: la neurona hace el producto interno y le aplica una
  **función de activación** (escalón, sigmoide, tanh, ReLU).
- Un perceptrón simple separa el espacio con **una recta** (un hiperplano).
- **Backpropagation:** se calcula una función de costo y se ajustan los pesos iterativamente siguiendo el
  **gradiente descendente** de la curva de error.

### Perceptrón multicapa y deep learning [C2]
- El **XOR** no se puede resolver con una sola recta: hace falta una **capa oculta**. Las regiones de
  decisión del MLP son combinaciones de las regiones de cada nodo (probar en playground.tensorflow.org).
- **Sobreentrenamiento** y cómo combatirlo: **regularización** y **dropout**.

| | Redes tipo perceptrón | Redes profundas |
|---|---|---|
| Capas | 2 o 3 | muchas, miles de nodos |
| Características | se extraen **a mano** (laborioso) | la red las **aprende sola** |
| Datos | pocos | necesita corpus grandes |

## Unidad 2: Procesamiento del lenguaje natural (C3–C5)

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
- **Métricas de generación:** BLEU, ROUGE, METEOR y TER (ver la [tabla de métricas](#métricas-de-toda-la-materia)).

## Unidad 3: Procesamiento digital de imágenes (C6)

- **Color:** RGB; **HSI/HSV** separan brillo de color.
- **Histograma:** cantidad de píxeles por nivel de gris.

| Tipo de operación | El resultado depende de | Ejemplos |
|---|---|---|
| **Puntual** | solo el valor del píxel | brillo (sumar un valor), contraste (ecualizar el histograma), umbralización, suma/resta/multiplicación de imágenes, normalización a [0, 1] |
| **Local** (filtrado) | el píxel y su vecindad | **suavizado** (máscara promediadora), **acentuado** (bordes: Roberts, Prewitt, Sobel, Canny) |
| **Global** | toda la imagen | transformaciones de la imagen completa |
| **Geométrica** | la posición del píxel | escalado, rotación, traslación, espejado, recorte, perspectiva |

- **Filtrado = convolución:** una máscara recorre la imagen calculando productos internos. Máscaras que
  suman 0 detectan bordes; las que suman 1 preservan los grises y realzan bordes (*sharpening*).
- **Aumentación de datos:** transformaciones geométricas y de color (más ruido gaussiano o sal y
  pimienta) para tener más variedad. Previene el sobreajuste y abarata el etiquetado, pero **los sesgos del
  dataset original persisten**.

## Unidad 4: Deep learning para imágenes (C7–C11)

### Clasificación: CNN y ViT [C7]
- Vectorizar la imagen para un MLP pierde la estructura espacial. La CNN hace **extracción de
  características + clasificación**.
- **Bloque conv + ReLU + pooling:** la convolución aprende filtros (*kernels*) a partir de los datos; el
  *stride* define el corrimiento. El **max pooling** reduce tamaño, aporta invariancia a traslación y
  reduce ruido.

| Arquitectura | Año | Aporte |
|---|---|---|
| LeNet | 1998 | primeras CNN, dígitos (MNIST) |
| AlexNet | 2012 | ganó ImageNet; popularizó GPU y redes profundas (62 M parámetros) |
| VGG | 2014 | muchas convoluciones chicas de 3×3 |
| GoogLeNet / Inception | 2014 | varios tamaños de filtro en la misma capa |
| ResNet | 2015 | **conexiones residuales**: resuelven el *vanishing gradient* |
| DenseNet | 2017 | cada capa recibe las salidas de todas las anteriores |
| MobileNet | 2017 | convoluciones separables: liviana para móviles |
| EfficientNet | 2019 | escala resolución, ancho y profundidad de forma balanceada |
| **ViT** | 2021 | Transformer sobre **parches** de la imagen: relaciones globales desde las primeras capas, pero necesita muchos datos y más cómputo |

### Transferencia de aprendizaje [C8]
- Reutilizar un modelo entrenado (por ejemplo en ImageNet) para otra tarea: menos datos, menos tiempo,
  mejor precisión.
- **Por qué funciona:** las primeras capas aprenden patrones genéricos (bordes, texturas); las últimas,
  patrones específicos. Cuanto más parecidos los dominios, más capas se reutilizan. Si son muy distintos
  hay **transferencia negativa** (*domain shift*).

| | Dominio similar | Dominio distinto |
|---|---|---|
| **Pocos datos** | extracción de características: entrenar solo el clasificador | extraer de capas más tempranas |
| **Muchos datos** | fine-tuning de las últimas capas | fine-tuning profundo o reentrenar con pesos preentrenados |

- **Fine-tuning en dos fases:** primero solo el clasificador, después descongelar las últimas capas.
- **Detalles que marcan la diferencia:** learning rate bajo (≈1e-5) para evitar el *catastrophic
  forgetting*; BatchNorm con `training=False`; **recompilar** después de cambiar `trainable`; el
  `preprocess_input` de cada red; `GlobalAveragePooling2D` en lugar de `Flatten`; respetar el tamaño de
  entrada (típicamente 224×224).
- **Dónde conseguir modelos:** Keras Applications, Kaggle Models, Hugging Face Hub, Model Zoo (revisar
  licencia, dataset y preprocesamiento).
- **Modelos fundacionales:** **CLIP** (zero-shot) y **DINOv2** (autosupervisado). La tendencia es pasar de
  entrenar un modelo a **adaptar uno fundacional**.
- **Grad-CAM:** mapa de calor de en qué se fija la red. Sirve para detectar **atajos** (marcas de agua,
  fondos, texto en radiografías).

### Detección de objetos [C9]
- **Salida:** caja delimitadora + clase + confianza.
- **R-CNN** (2014) → **Fast R-CNN** (la CNN corre una sola vez) → **Faster R-CNN** (una segunda red propone
  las regiones).
- **YOLO** (*You Only Look Once*): una sola red divide la imagen en celdas y predice cajas y clases.
  Evolución: v2 (Darknet-19, multiescala) → v3 (Darknet-53, 3 escalas) → v4 (CSPDarknet53) → YOLOX
  (desacopla clasificación y localización) → v5 → v6 → v7 (*focal loss*, 155 FPS) → v8 (modular, edge) →
  v9 (PGI, GELAN). En la práctica usamos **YOLOv11** y **YOLO26**.
- **DETR** (2020): Transformer + CNN, sin heurísticas. **RT-DETR** (2024): detección de punta a punta en
  tiempo real, sin el posprocesamiento de YOLO.
- **Métricas:** IoU, AP y mAP (ver la [tabla de métricas](#métricas-de-toda-la-materia)).

### Segmentación [C10]

| Tipo | Qué hace |
|---|---|
| **Semántica** | asigna una clase a cada píxel |
| **De instancias** | distingue objetos individuales de la misma clase |
| **Panóptica** | las dos a la vez |

| Modelo | Aporte |
|---|---|
| **FCN** (2015) | CNN sin capas densas; vuelve al tamaño original con convolución transpuesta |
| **U-Net** (2015) | *skip connections*; pensada para imágenes médicas con pocos ejemplos |
| **Mask R-CNN** (2017) | Faster R-CNN + una rama que genera la máscara de cada objeto |
| **SegFormer** (2021) | encoder con atención + decoder MLP multiescala; tiempo real |
| **Mask2Former** (2022) | segmentación panóptica con atención enmascarada |
| **SAM** (2023) | segmenta "cualquier cosa" con prompts (puntos, cajas, máscaras), zero-shot |

### Generación de imágenes y transferencia de estilo [C11]
- **VAE** (2014): codifica en un **espacio latente** probabilístico y genera desde ahí (también limpia ruido).
- **GAN** (2014): un **generador** y un **discriminador** compiten.
- **Difusión:** se agrega ruido gradualmente y se aprende a quitarlo (difusión inversa).
  **Text-to-image:** el texto se codifica en vectores y guía el *denoising* durante cientos de pasos.
  Ejemplos: Stable Diffusion 3.5, DALL-E 3, Imagen, Midjourney.
- **Transferencia de estilo:** el **contenido** sale de las capas profundas; el **estilo**, de las
  correlaciones entre canales (texturas). Se minimiza una pérdida que combina los dos.

## Modelos multimodales (C12)

- **Límite de los clasificadores:** clases fijas y etiquetado manual. La alternativa es la **supervisión
  desde el lenguaje**: millones de pares (imagen, texto) de la web.
- **Contrastive learning:** acercar el par correcto (imagen, su texto) y alejar los demás. No hay etiquetas
  de clase.
- **CLIP** (OpenAI, 2021): un encoder de imagen (ResNet o ViT) y uno de texto (Transformer) que terminan en
  el **mismo espacio**. ~400 M de pares y batches de ~32.000. En un batch de N pares, la matriz N×N tiene los
  positivos en la diagonal.
- **Zero-shot:** se escriben las clases como prompts ("una foto de un {clase}") y se elige la más cercana.
  **El prompt importa**; *prompt ensembling* promedia varias plantillas. En ImageNet iguala a un ResNet-50
  supervisado (~76 % top-1) sin ver ninguna imagen etiquetada.
- **Limitaciones:** sesgo al objeto más grande, relaciones espaciales, se engaña con texto dentro de la
  imagen (ataque tipográfico), sesgos demográficos, dominios lejanos (médicas), solo inglés.
- **Búsqueda semántica:** indexar el embedding de cada imagen, embeber la consulta, rankear por coseno y
  quedarse con el top-K (a escala, con un índice vectorial como FAISS). **Se evalúa con Recall@K** (K = 1, 5, 10).
- **Familia:** ALIGN, OpenCLIP, SigLIP / SigLIP2, Meta CLIP 2. **Stable Diffusion** usa el encoder de texto
  de CLIP.
- **CLIP compara, no escribe.** Para describir hace falta **captioning** (BLIP, GIT); para preguntas,
  **VQA**. Los **VLM** (LLaVA, Qwen-VL, PaliGemma) conectan un encoder visual a un LLM (BLIP-2 con
  Q-Former; LLaVA con una proyección).

| Quiero… | Uso |
|---|---|
| Clasificar con clases arbitrarias, sin entrenar | CLIP zero-shot |
| Buscar imágenes con texto | CLIP + similitud |
| Describir una imagen | captioning (BLIP) |
| Responder preguntas sobre una imagen | VQA / VLM |
| Generar imágenes desde texto | difusión condicionada |

## Sesgo, equidad y robustez (C13)

**Un buen número global no garantiza un buen modelo:** un 95 % de accuracy puede esconder un grupo con
muchos más errores.

- **Casos reales:** COMPAS (reincidencia), Gender Shades (34,7 % de error en mujeres de piel oscura contra
  0,8 % en hombres de piel clara), reclutamiento de Amazon.
- **Fuentes del sesgo:** datos históricos, muestreo, etiquetado, medición con **variables proxy** (costo
  médico como proxy de necesidad), objetivo que optimiza el promedio, uso en otro contexto. Quitar el
  atributo sensible no alcanza: otras variables lo codifican.
- **Bucles de retroalimentación:** las predicciones cambian los datos futuros (patrullaje predictivo,
  recomendadores).

| Definición de equidad | Condición | Idea |
|---|---|---|
| **Paridad demográfica** | P(Ŷ=1 \| A=a) = P(Ŷ=1 \| A=b) | misma tasa de positivos |
| **Igualdad de oportunidades** | TPR_a = TPR_b | entre quienes lo merecen, misma chance (*equalized odds* exige además igual FPR) |
| **Paridad predictiva / calibración** | P(Y=1 \| Ŷ=1, A) igual | un "positivo" vale lo mismo en cada grupo |

- **No se pueden cumplir todas** a la vez si las tasas base difieren (Kleinberg et al., 2016). Elegir es
  una decisión de contexto y de valores.
- **Medir por subgrupos**, con interseccionalidad y reportando el tamaño de cada grupo.
- **Mitigación:** antes (rebalancear datos), durante (restricciones en la pérdida), después (umbrales por
  grupo). Con *fairlearn*: `ExponentiatedGradient` y `ThresholdOptimizer`.
- **Ejemplos adversariales:** cambios imperceptibles cambian la predicción (el panda que pasa a "gibbon" con
  99,3 %). **FGSM:** `x_adv = x + ε · sign(∇x L)`. Otros ataques: PGD, dirigidos, black-box, físicos
  (stickers en señales), texto (prompt injection).
- **Defensas:** *adversarial training* (la más usada), detección, robustez certificada. Ninguna es completa.
- **Atajos y cambio de distribución:** el lobo vs. husky que miraba la nieve; benchmarks ImageNet-C,
  ImageNet-R y WILDS.
- **Checklist de evaluación robusta:** métricas por subgrupo, tests de comportamiento (CheckList), fuera de
  distribución y bajo ataques, calibración, análisis de errores a mano, monitoreo en producción.
- **Práctica responsable:** Datasheets y Model Cards, *human-in-the-loop* en decisiones de alto impacto,
  privacidad, AI Act de la UE.

## Del modelado al mundo real (C14)

- **Nube:** Azure (ML Studio), AWS, Google Cloud. **APIs de LLM:** OpenAI, Anthropic, Groq (LPU).
- **Asistente vs. agente:** el asistente responde a comandos y no tiene memoria persistente; el **agente**
  planifica, divide tareas, usa herramientas y tiene memoria.
- **MLOps:** prácticas para el ciclo de vida de los modelos (inspirado en DevOps): seguimiento de
  experimentos, pruebas automáticas, monitoreo y reentrenamiento continuo.

## Métricas de toda la materia

| Métrica | Dónde | Qué mide |
|---|---|---|
| Accuracy, F1 | toda la materia | aciertos globales; F1 = media armónica de precisión y recall |
| **BLEU** | C5, C12 | traducción/captioning: coincidencia de n-gramas con referencias |
| **ROUGE** | C5 | resúmenes: superposición de n-gramas (orientada a recall) |
| **METEOR** | C5, C12 | traducción: considera sinónimos y orden |
| **TER** | C5 | ediciones necesarias para llegar a la referencia |
| **CIDEr** | C12 | captioning |
| **IoU** | C9 | superposición entre la caja predicha y la real |
| **AP / mAP** | C9 | área bajo la curva precisión-recall; mAP promedia todas las clases |
| **Recall@K** | C12 | % de consultas con el resultado correcto en el top-K (retrieval) |
| **TPR, FPR por grupo** | C13 | equidad: brechas entre subgrupos |
| **Calibración** | C13 | ¿la confianza refleja la probabilidad real? |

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

Ver también la [guía de RAG](../guia-rag/modulo-4-pinecone-rag-hibrido.md).

## Preguntas de repaso

Estilo parcial: conceptuales, de opción múltiple. Las respuestas están en la sección indicada.

1. ¿Por qué un perceptrón simple no resuelve el XOR? → [Unidad 1](#perceptrón-multicapa-y-deep-learning-c2)
2. ¿Qué diferencia hay entre lematización y radicalización? → [C3](#conceptos-y-preprocesamiento-c3)
3. ¿Qué predice CBOW y qué predice Skip-gram? → [C4](#modelos-estadísticos-y-representaciones-vectoriales-c4)
4. ¿Qué problema de las RNN resuelve la LSTM y cómo? → [C5](#redes-neuronales-en-pln-llm-y-rag-c5)
5. ¿Para qué tarea usarías un modelo solo encoder y para cuál uno solo decoder? → [C5](#redes-neuronales-en-pln-llm-y-rag-c5)
6. ¿Una máscara de convolución que suma 0 suaviza o detecta bordes? → [C6](#unidad-3-procesamiento-digital-de-imágenes-c6)
7. ¿Qué aportaron las conexiones residuales de ResNet? → [C7](#clasificación-cnn-y-vit-c7)
8. Con pocos datos y un dominio parecido a ImageNet, ¿extracción de características o fine-tuning? → [C8](#transferencia-de-aprendizaje-c8)
9. ¿Por qué se usa un learning rate bajo en el fine-tuning? → [C8](#transferencia-de-aprendizaje-c8)
10. ¿Qué mide IoU y qué mide mAP? → [C9](#detección-de-objetos-c9)
11. ¿Qué diferencia hay entre segmentación semántica, de instancias y panóptica? → [C10](#segmentación-c10)
12. ¿Cómo aprende una GAN y cómo aprende un modelo de difusión? → [C11](#generación-de-imágenes-y-transferencia-de-estilo-c11)
13. ¿Por qué CLIP puede clasificar sin haber visto ejemplos etiquetados? → [C12](#modelos-multimodales-c12)
14. ¿CLIP puede describir una imagen? ¿Qué usarías en su lugar? → [C12](#modelos-multimodales-c12)
15. ¿Por qué no se pueden cumplir a la vez todas las definiciones de equidad? → [C13](#sesgo-equidad-y-robustez-c13)
16. ¿Qué hace FGSM y por qué funciona? → [C13](#sesgo-equidad-y-robustez-c13)
17. ¿Qué diferencia a un agente de un asistente? → [C14](#del-modelado-al-mundo-real-c14)

## Notebooks por clase

| Clase | Notebooks |
|---|---|
| C1 | `NN1_celsius_fahrenheit`, `NN2_breast` |
| C2 | `NN3_XOR`, `NN4_wine_quality`, `NN5_comandos_por_voz` |
| C3 | `PLN_tecnicas_procesamiento_texto` |
| C4 | `PLN_modelos_estadísticos`, `PLN_representaciones_vectoriales`, `PLN_embeddings-palabras` |
| C5 | `PLN_demo_LLM`, `PLN_RAG_pipeline` |
| C6 | `PDI_operaciones_puntuales`, `PDI_filtrado-transformaciones` |
| C7 | `Vision_CNN_clasificacion_de_digitos`, `Vision_cat_vs_dogs`, `Vision_ViT` |
| C8 | `Vision_Transfer1_Usando_modelos_preentrenados`, `Vision_Transfer2_Embeddings_visuales`, `Vision_Transfer3_entrenamientos` |
| C9 | `Vision-Deteccion_YOLO26_RTDETR`, `Vision_Mates-YOLOv11` |
| C10 | `Vision_U_Net_pet_segmentation`, `Vision_Fine_tune_SegFormer`, `Vision_Inferencia_con_Mask2Former`, `Vision_SAM` |
| C11 | `Vision_Generacion_GAN`, `Vision_Difusion_desde_cero_MNIST`, `Vision_SD_Turbo_texto_a_imagen`, `Vision_Edicion_por_instruccion_InstructPix2Pix`, `Vision_Transferencia_de_estilo_paso_a_paso` |
| C12 | notebook de modelos multimodales (CLIP zero-shot, búsqueda, BLIP, VQA) |
| C13 | práctica de subgrupos con *fairlearn* y FGSM |
| C14 | demos con la API de Groq y agentes |

Los notebooks y presentaciones son material de la cátedra y no se incluyen en este repo.
