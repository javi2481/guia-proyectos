# Diseno de un cambio

1. Identifica quien necesita el resultado, para que y que queda fuera del alcance.
2. Describe el comportamiento esperado con ejemplos de exito y de fallo. Si hay consumidores existentes, aclara que comportamiento deben conservar.
3. Identifica el supuesto mas costoso de equivocarse y, si hace falta, compruebalo con una exploracion acotada.
4. Elige el recorrido minimo completo que permita verificar el resultado.
5. Decide como verificar y entregar el cambio. Si una interrupcion puede dejar efectos parciales, define como detectarlos y recuperarlos.

En desarrollo guiado por especificaciones (SDD), los ejemplos y criterios de aceptacion orientan la implementacion. Un cambio local puede expresarse en unas lineas. Varios consumidores, efectos externos o cambios dificiles de revertir justifican una especificacion mas detallada.

Consulta [arquitectura](arquitectura.md) para ubicar contratos y responsabilidades, [testing](testing.md) para verificar el comportamiento y [seguridad](seguridad.md) cuando intervengan datos, permisos o acciones externas.
