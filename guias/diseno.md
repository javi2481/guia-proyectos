# Diseno de un cambio

1. Identifica quien necesita el resultado, para que y que queda fuera del alcance.
2. Describe el comportamiento esperado con ejemplos de exito y de fallo. Si hay consumidores existentes, aclara que comportamiento deben conservar.
3. Identifica el supuesto mas costoso de equivocarse y, si hace falta, compruebalo con una exploracion acotada.
4. Elige el recorrido minimo completo que permita verificar el resultado.
5. Decide como verificar y entregar el cambio. Si una interrupcion puede dejar efectos parciales, define como detectarlos y recuperarlos.

En desarrollo guiado por especificaciones (SDD), los ejemplos y criterios de aceptacion orientan la implementacion. Un cambio local puede expresarse en unas lineas. Varios consumidores, efectos externos o cambios dificiles de revertir justifican una especificacion mas detallada.

## Especificaciones con agentes de IA

- **La spec vive en un archivo**, no en el historial del chat: se puede revisar, retomar en otra sesion y pasar a otra persona.
- **Tres piezas distintas:** las reglas permanentes van en `AGENTS.md`; lo que debe hacer un cambio, en la spec; como construirlo, en el plan.
- **Rigor segun el cambio:** una spec breve para un prototipo o un cambio local; una spec que se mantiene junto al codigo (con duenio y regla de actualizacion) para lo que va a seguir creciendo. Una spec vieja que nadie actualiza es peor que ninguna.
- **Revisar el plan antes de ejecutarlo:** arquitectura, seguridad y como se va a probar. Despues se ejecuta en pasos chicos y verificables.
- **En sistemas con IA, la spec incluye como se mide:** golden set, metricas y umbral (ver [evaluacion-ia](evaluacion-ia.md)).

Consulta [arquitectura](arquitectura.md) para ubicar contratos y responsabilidades, [testing](testing.md) para verificar el comportamiento, [evaluacion-ia](evaluacion-ia.md) si el sistema usa modelos de IA y [seguridad](seguridad.md) cuando intervengan datos, permisos o acciones externas.
