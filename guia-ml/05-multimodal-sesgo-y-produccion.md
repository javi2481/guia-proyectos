# Multimodal, sesgo y producción (C12–C14)

[← Índice de la guía](README.md)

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
