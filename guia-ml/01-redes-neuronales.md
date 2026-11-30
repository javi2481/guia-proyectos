# Redes neuronales (C1–C2)

[← Índice de la guía](README.md)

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
