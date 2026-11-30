# Métricas, preguntas de repaso y notebooks

[← Índice de la guía](README.md)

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

## Preguntas de repaso

Estilo parcial: conceptuales, de opción múltiple. Las respuestas están en la sección indicada.

1. ¿Por qué un perceptrón simple no resuelve el XOR? → [Unidad 1](01-redes-neuronales.md#perceptrón-multicapa-y-deep-learning-c2)
2. ¿Qué diferencia hay entre lematización y radicalización? → [C3](02-pln.md#conceptos-y-preprocesamiento-c3)
3. ¿Qué predice CBOW y qué predice Skip-gram? → [C4](02-pln.md#modelos-estadísticos-y-representaciones-vectoriales-c4)
4. ¿Qué problema de las RNN resuelve la LSTM y cómo? → [C5](02-pln.md#redes-neuronales-en-pln-llm-y-rag-c5)
5. ¿Para qué tarea usarías un modelo solo encoder y para cuál uno solo decoder? → [C5](02-pln.md#redes-neuronales-en-pln-llm-y-rag-c5)
6. ¿Una máscara de convolución que suma 0 suaviza o detecta bordes? → [C6](03-imagenes-cnn-y-transferencia.md#unidad-3-procesamiento-digital-de-imágenes-c6)
7. ¿Qué aportaron las conexiones residuales de ResNet? → [C7](03-imagenes-cnn-y-transferencia.md#clasificación-cnn-y-vit-c7)
8. Con pocos datos y un dominio parecido a ImageNet, ¿extracción de características o fine-tuning? → [C8](03-imagenes-cnn-y-transferencia.md#transferencia-de-aprendizaje-c8)
9. ¿Por qué se usa un learning rate bajo en el fine-tuning? → [C8](03-imagenes-cnn-y-transferencia.md#transferencia-de-aprendizaje-c8)
10. ¿Qué mide IoU y qué mide mAP? → [C9](04-deteccion-segmentacion-generacion.md#detección-de-objetos-c9)
11. ¿Qué diferencia hay entre segmentación semántica, de instancias y panóptica? → [C10](04-deteccion-segmentacion-generacion.md#segmentación-c10)
12. ¿Cómo aprende una GAN y cómo aprende un modelo de difusión? → [C11](04-deteccion-segmentacion-generacion.md#generación-de-imágenes-y-transferencia-de-estilo-c11)
13. ¿Por qué CLIP puede clasificar sin haber visto ejemplos etiquetados? → [C12](05-multimodal-sesgo-y-produccion.md#modelos-multimodales-c12)
14. ¿CLIP puede describir una imagen? ¿Qué usarías en su lugar? → [C12](05-multimodal-sesgo-y-produccion.md#modelos-multimodales-c12)
15. ¿Por qué no se pueden cumplir a la vez todas las definiciones de equidad? → [C13](05-multimodal-sesgo-y-produccion.md#sesgo-equidad-y-robustez-c13)
16. ¿Qué hace FGSM y por qué funciona? → [C13](05-multimodal-sesgo-y-produccion.md#sesgo-equidad-y-robustez-c13)
17. ¿Qué diferencia a un agente de un asistente? → [C14](05-multimodal-sesgo-y-produccion.md#del-modelado-al-mundo-real-c14)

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
