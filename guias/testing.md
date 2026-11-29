# Testing: probar lo que importa, primero el test

Objetivo: que un error obvio nunca llegue a producción y que se pueda cambiar el código sin miedo.

## 1. TDD: primero el test

Para toda lógica nueva o que se cambia:

1. **Rojo:** escribí el test que describe el comportamiento esperado y miralo fallar.
2. **Verde:** escribí el código mínimo que lo hace pasar.
3. **Refactor:** limpiá con los tests en verde.

Si un test de funcionalidad nueva pasa de entrada, verificá si el comportamiento ya existe o si el test no detecta el cambio. Antes de refactorizar, un test que ya pasa puede fijar el comportamiento existente. Elegí el nivel de prueba según el fallo que quieras detectar.

En un **refactor** (cambiar la forma sin cambiar el comportamiento), los tests existentes son la red: tienen que pasar antes y después, sin tocarlos.

**Excepción: exploraciones.** Para comprobar un supuesto (ver [diseño](diseno.md), paso 3) se puede escribir código descartable sin tests. Ese código no se mergea: lo que se aprende se vuelve a escribir con TDD.

## 2. Qué tipo de test para qué

| Tipo | Prueba | Ejemplo |
|---|---|---|
| **Unitario** | una función del dominio, sin efectos | el cupón vencido no aplica descuento |
| **Contrato** | la forma de la entrada y la salida | `POST /pedidos` sin ítems responde 422 |
| **Integración** | varias piezas juntas, en local | guardar un pedido en una base de prueba y leerlo |
| **Humo (smoke)** | que el sistema arranca y responde | el servicio levanta y el chequeo de salud da 200 |
| **Calidad o rendimiento** | que el resultado sigue dentro de lo aceptable | la búsqueda responde en menos de 200 ms con 10 000 registros |

- La mayoría son unitarios y de contrato: rápidos y deterministas.
- Los chequeos de calidad o rendimiento se usan con cuidado: umbral justificado, datos fijos, entorno controlado. No reemplazan a los tests funcionales.

## 3. Buenas prácticas

- **Un test, un comportamiento**, con un nombre que lo diga: `test_pedido_sin_items_da_error`.
- **Deterministas:** sin depender de la hora (se inyecta un reloj), del azar (semilla fija), de la red ni del orden de ejecución.
- **Sin credenciales ni servicios externos:** lo remoto se reemplaza por algo local (carpeta temporal, base en memoria o en un contenedor, servidor falso). Lo que solo se puede probar contra el servicio real se marca como verificación manual.
- **Probar los errores también:** entradas inválidas, archivos que faltan, límites del rango. Que falle de forma controlada es comportamiento esperado.
- **Probar comportamiento, no implementación:** un test no debería romperse si se reorganiza el código por dentro sin cambiar lo que hace. Pocos mocks, y solo en los bordes.
- **Setup compartido en un solo lugar** (fixtures, helpers de test o factories del framework); nada de copiar el mismo setup en cada archivo.
- **Rápidos:** si la suite tarda minutos, se deja de correr.

## 4. En CI

- Los tests, el linter y el formateador corren en cada PR y en cada push a la rama principal.
- **Si algo falla, no se publica nada** (los tests son la barrera antes del build o del release).
- Lo que el CI necesita (datos, servicios de prueba) se obtiene igual que en local, sin pasos manuales escondidos.

## Checklist antes de cerrar un cambio

- [ ] Cada comportamiento nuevo tiene su test, escrito antes del código.
- [ ] Los casos de error están probados.
- [ ] La suite completa pasa en local y en CI.
- [ ] Ningún test depende de credenciales, de la red, de la hora o del orden.
