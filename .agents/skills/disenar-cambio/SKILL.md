---
name: disenar-cambio
description: Releva y diseña cambios de software, funcionalidades e integraciones. Usala para convertir requisitos ambiguos en criterios de aceptación, contratos y un plan de arquitectura verificable antes de editar.
---

# Diseñar un cambio

1. Leé las instrucciones del proyecto. Seguí el recorrido actual desde la entrada hasta los efectos externos. Identificá quién usa el resultado y qué contratos deben seguir funcionando.
2. Definí alcance, comportamiento esperado y criterios verificables. Incluí un caso exitoso y los fallos relevantes. Si una decisión cambia negocio, compatibilidad o permisos y no podés inferirla, pedí aclaración.
3. Ubicá cada responsabilidad en los módulos existentes. Dejá visibles los pasos en el punto de entrada, ubicá reglas de negocio en el dominio y aislá el acceso a proveedores en el cliente correspondiente. Justificá nuevas dependencias, capas o interfaces con una necesidad actual.
4. Revisá validación de entradas, autorización donde se ejecuta el efecto, datos sensibles en logs y recuperación ante fallos parciales. En integraciones, definí tiempo de espera, errores recuperables y cómo evitar efectos duplicados. Consultá `verificar-documentacion` si el diseño depende de una API o versión externa.
5. Entregá una spec breve con alcance, archivos o módulos afectados, criterios y pruebas asociadas. Identificá las decisiones que requieren aprobación según las reglas del proyecto.

Para ampliar algún punto, consultá [diseño](../../../guias/diseno.md), [arquitectura](../../../guias/arquitectura.md), [legibilidad](../../../guias/legibilidad.md) o [seguridad](../../../guias/seguridad.md).
