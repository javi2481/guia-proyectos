# Estimación de costos de un sistema con LLM

> Los precios cambian seguido: completar siempre con la página de precios vigente de cada proveedor y
> anotar la fecha de consulta. Los valores de ejemplo son ilustrativos.

**Precios consultados el:** AAAA-MM-DD

## 1. Supuestos de uso

| Supuesto | Valor |
|---|---|
| Consultas por día | |
| Días por mes | |
| Tokens de la pregunta (promedio) | |
| Chunks enviados al LLM (k) | |
| Tokens por chunk | |
| Tokens del system prompt | |
| Tokens de la respuesta (promedio) | |
| Documentos a indexar (tokens totales) | |
| Reindexaciones por mes | |

## 2. Fórmulas

```text
tokens_entrada_por_consulta = system_prompt + pregunta + (k × tokens_por_chunk)
tokens_salida_por_consulta  = respuesta

costo_llm_mensual = consultas_mes × ( tokens_entrada × precio_entrada
                                    + tokens_salida  × precio_salida ) / 1.000.000

costo_embeddings_consultas = consultas_mes × tokens_pregunta × precio_embedding / 1.000.000
costo_indexacion           = tokens_documentos × reindexaciones × precio_embedding / 1.000.000

costo_total_mensual = costo_llm + costo_embeddings + costo_indexacion
                    + base_vectorial + infraestructura + observabilidad
```

Los precios de los proveedores suelen expresarse **por millón de tokens**; de ahí la división.

## 3. Ejemplo (ilustrativo)

1.000 consultas por día, 30 días; system prompt 300, pregunta 50, k = 5 chunks de 500 tokens, respuesta 300.

- Entrada por consulta: 300 + 50 + 2.500 = **2.850 tokens**.
- Salida por consulta: **300 tokens**.
- Por mes: 30.000 consultas × 2.850 = **85,5 M tokens de entrada** y 30.000 × 300 = **9 M de salida**.

Ahí se ve la palanca principal: el contexto recuperado (k × tokens por chunk) es casi el 90 % de la entrada.
Bajar k de 5 a 3 reduce la entrada cerca de un 35 %, siempre que la evaluación confirme que la calidad no cae.

## 4. Palancas para bajar el costo

| Palanca | Efecto | Verificar con |
|---|---|---|
| Menos chunks (k) o chunks más chicos | Menos tokens de entrada | Recall@k y fidelidad en el golden set |
| Modelo más barato para tareas simples | Precio por token menor | Calidad en el golden set |
| Caché de preguntas repetidas | Evita llamadas | Tasa de aciertos de la caché |
| Caché del system prompt (si el proveedor lo ofrece) | Abarata la parte fija del prompt | Factura |
| Tope de tokens y de pedidos por usuario | Evita picos | Monitoreo de costo |
