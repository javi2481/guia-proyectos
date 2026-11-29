# Diseño de un cambio

Objetivo: saber qué se va a construir, cómo se sabe que funciona y qué queda afuera, antes de escribir código.

## Pasos

1. **Para quién y para qué.** Identificá quién necesita el resultado, para qué lo usa y qué queda fuera del alcance.
2. **Comportamiento con ejemplos.** Describí el comportamiento esperado con ejemplos de éxito y de fallo. Si hay consumidores existentes, aclará qué comportamiento deben conservar.
3. **El supuesto más riesgoso.** Identificá el supuesto más costoso de equivocarse y, si hace falta, comprobalo con una exploración acotada (código descartable, ver [testing](testing.md)).
4. **El recorrido mínimo completo.** Elegí la versión más chica que atraviese todas las capas y se pueda verificar de punta a punta. Lo demás viene después.
5. **Verificación y entrega.** Decidí cómo se verifica y cómo se entrega. Si una interrupción puede dejar efectos parciales (un pago a medias, un archivo cortado), definí cómo detectarlos y recuperarlos.

## Cuánto detalle hace falta

Los ejemplos y criterios de aceptación orientan la implementación (desarrollo guiado por especificaciones).

- **Un cambio local** se explica en unas líneas en el PR.
- **Varios consumidores, efectos externos o cambios difíciles de revertir** justifican una especificación escrita con la [plantilla](../plantillas/spec.md).

## Ejemplo

```markdown
# Cupones de descuento en el carrito

**Para quién y para qué:** clientes que recibieron un código por email; marketing quiere medir campañas.
**Fuera de alcance:** cupones combinables, cupones por categoría, panel para crearlos.

**Comportamiento:**
- Cupón válido `DESC10` sobre $1000 → total $900.
- Cupón vencido → se ignora y se avisa "El cupón venció el 01/11".
- Cupón inexistente → error "Cupón no válido", el total no cambia.
- El total nunca baja de $0.
- Conservar: el cálculo de envío sigue igual con o sin cupón.

**Supuesto riesgoso:** que el proveedor de pagos acepte un monto distinto al del carrito original.
Se prueba con una exploración contra su entorno de prueba antes de empezar.

**Recorrido mínimo:** un cupón de porcentaje fijo, cargado a mano en la base, aplicado en el checkout.
**Verificación:** tests unitarios del cálculo, test de contrato del endpoint, una compra de prueba en staging.
**Efectos parciales:** el uso del cupón se registra en la misma transacción que el pedido.
```

Consultá [arquitectura](arquitectura.md) para ubicar contratos y responsabilidades, [testing](testing.md) para verificar el comportamiento y [seguridad](seguridad.md) cuando intervengan datos, permisos o acciones externas.
