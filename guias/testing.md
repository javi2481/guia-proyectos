# Testing: probar lo que importa, primero el test

Objetivo: que un error obvio nunca llegue a produccion y que se pueda cambiar el codigo sin miedo.

## 1. TDD: primero el test

Para toda logica nueva o que se cambia:

1. **Rojo:** escribir el test que describe el comportamiento esperado y verlo fallar.
2. **Verde:** escribir el codigo minimo que lo hace pasar.
3. **Refactor:** limpiar con los tests en verde.

Si un test de funcionalidad nueva pasa de entrada, verifica si el comportamiento ya existe o si el test no detecta el cambio. Antes de refactorizar, un test que ya pasa puede fijar el comportamiento existente. Elegi el nivel de prueba segun el fallo que quieras detectar.

En un **refactor** (cambiar la forma sin cambiar el comportamiento), los tests existentes son la red: tienen que pasar antes y despues, sin tocarlos.

### TDD con agentes de IA

- **Una persona escribe o revisa los tests antes de la implementacion.** Si el agente escribe el test y el codigo, que pasen solo prueba que el agente coincide consigo mismo.
- **Confirmar el rojo de verdad:** correr el test y verlo fallar antes de implementar. Los agentes tienden a saltear este paso o a escribir los tests despues del codigo.
- **Ciclos chicos:** un comportamiento por vuelta. Menos contexto para el agente y menos dano si se equivoca.
- **No tocar un test para que pase.** Si el agente cambia una asercion, se revisa como un cambio de comportamiento, no como un arreglo.

## 2. Que tipo de test para que

| Tipo | Prueba | Ejemplo |
|---|---|---|
| **Unitario** | una funcion pura, chica | el umbral elige LOW/MEDIUM/HIGH bien |
| **Contrato** | la forma de la entrada y la salida | `/predict` rechaza un campo faltante con 422 |
| **Integracion** | varias piezas juntas, en local | cargar el modelo real y predecir un caso |
| **Humo (smoke)** | que el sistema arranca y responde | la imagen levanta y `/health` da 200 |
| **Chequeo de calidad** | que el resultado sigue siendo aceptable | el recall en test no baja del minimo acordado |

- La mayoria son unitarios y de contrato: rapidos y deterministas.
- Los chequeos de calidad (metricas de un modelo) se usan con cuidado: umbral justificado, datos fijos, semilla fija. No reemplazan a los tests funcionales.
- En sistemas con LLM, RAG o agentes, el chequeo de calidad es la evaluacion contra el golden set: ver [evaluacion-ia](evaluacion-ia.md). Las funciones que calculan las metricas llevan sus propios tests unitarios.

## 3. Buenas practicas

- **Un test, un comportamiento**, con un nombre que lo diga: `test_total_charges_vacio_va_como_null`.
- **Deterministas:** semillas fijas, sin depender de la hora, de la red ni del orden de ejecucion.
- **Sin credenciales ni servicios externos:** lo remoto se reemplaza por algo local (carpeta temporal, servidor en memoria). Lo que solo se puede probar contra el servicio real se marca como verificacion manual.
- **Probar los errores tambien:** entradas invalidas, archivos que faltan, limites del rango. Que falle de forma controlada es comportamiento esperado.
- **Fixtures compartidas** en `conftest.py`; nada de copiar el mismo setup en cada archivo.
- **Rapidos:** si la suite tarda minutos, se deja de correr.

## 4. En CI

- Los tests corren en cada PR y en cada push a la rama principal.
- **Si un test falla, no se publica nada** (los tests son la barrera antes del build o del release).
- Lo que el CI necesita (datos, modelo) se obtiene igual que en local, sin pasos manuales escondidos.
- Lo que llama a APIs pagas (una evaluacion con LLM) se separa de la suite rapida: corre en la rama principal, a mano o con un presupuesto acordado.

## Checklist antes de cerrar un cambio

- [ ] Cada comportamiento nuevo tiene su test, escrito antes del codigo.
- [ ] Los casos de error estan probados.
- [ ] La suite completa pasa en local y en CI.
- [ ] Ningun test depende de credenciales, de la red o del orden.
