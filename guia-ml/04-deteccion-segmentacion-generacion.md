# Detección, segmentación y generación (C9–C11)

[← Índice de la guía](README.md)

## Detección de objetos [C9]
- **Salida:** caja delimitadora + clase + confianza.
- **R-CNN** (2014) → **Fast R-CNN** (la CNN corre una sola vez) → **Faster R-CNN** (una segunda red propone
  las regiones).
- **YOLO** (*You Only Look Once*): una sola red divide la imagen en celdas y predice cajas y clases.
  Evolución: v2 (Darknet-19, multiescala) → v3 (Darknet-53, 3 escalas) → v4 (CSPDarknet53) → YOLOX
  (desacopla clasificación y localización) → v5 → v6 → v7 (*focal loss*, 155 FPS) → v8 (modular, edge) →
  v9 (PGI, GELAN). En la práctica usamos **YOLOv11** y **YOLO26**.
- **DETR** (2020): Transformer + CNN, sin heurísticas. **RT-DETR** (2024): detección de punta a punta en
  tiempo real, sin el posprocesamiento de YOLO.
- **Métricas:** IoU, AP y mAP (ver la [tabla de métricas](06-metricas-y-repaso.md#métricas-de-toda-la-materia)).

## Segmentación [C10]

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

## Generación de imágenes y transferencia de estilo [C11]
- **VAE** (2014): codifica en un **espacio latente** probabilístico y genera desde ahí (también limpia ruido).
- **GAN** (2014): un **generador** y un **discriminador** compiten.
- **Difusión:** se agrega ruido gradualmente y se aprende a quitarlo (difusión inversa).
  **Text-to-image:** el texto se codifica en vectores y guía el *denoising* durante cientos de pasos.
  Ejemplos: Stable Diffusion 3.5, DALL-E 3, Imagen, Midjourney.
- **Transferencia de estilo:** el **contenido** sale de las capas profundas; el **estilo**, de las
  correlaciones entre canales (texturas). Se minimiza una pérdida que combina los dos.
