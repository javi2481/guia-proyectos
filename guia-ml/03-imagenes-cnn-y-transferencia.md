# Imágenes: procesamiento, CNN y transferencia (C6–C8)

[← Índice de la guía](README.md)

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

## Unidad 4: Deep learning para imágenes (C7–C8; sigue en el archivo 04)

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
