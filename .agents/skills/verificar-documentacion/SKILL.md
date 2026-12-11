---
name: verificar-documentacion
description: Verifica documentación oficial para una versión concreta de un framework, SDK, herramienta o API. Usala antes de elegir una dependencia, llamar una API externa, usar un símbolo desconocido o migrar código.
---

# Verificar documentación oficial

1. Identificá paquete, producto y versión instalada mediante lockfile, manifiesto o información del runtime. Para una dependencia nueva, explicitá la versión propuesta y su compatibilidad. Si la versión no puede determinarse, registralo.
2. Consultá la referencia oficial para esa versión, el tag del repositorio oficial o la guía de migración del proveedor. Si Context7 está disponible, usalo para localizar referencias por versión y corroborá la procedencia en la fuente oficial. Para OpenAI preferí su servidor oficial de documentación cuando esté disponible.
3. Verificá símbolo, firma, requisitos del runtime y estado de deprecación. En APIs remotas contemplá por separado la versión del SDK y la versión del servicio. Si solo existe documentación de otra versión, marcá el dato como pendiente y no lo uses para afirmar compatibilidad.
4. Entregá versión verificada, URLs oficiales concretas, el símbolo o patrón recomendado y una verificación reproducible cuando sea posible. Ante una migración, explicá qué cambia y conservá la dependencia fijada hasta que su actualización esté autorizada.

Ejemplo de salida: dependencia y versión detectadas → referencia oficial correspondiente → decisión y prueba que detectaría una incompatibilidad.
