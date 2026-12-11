---
name: implementar-con-tdd
description: Implementa cambios de comportamiento y arregla bugs con pruebas. Usala para reproducir un fallo, fijar una regresión o implementar un criterio de aceptación con rojo, verde y refactor.
---

# Implementar con TDD

1. Identificá un criterio verificable o el síntoma original. Elegí la prueba más cercana al fallo que querés detectar. Para un refactor, empezá fijando el comportamiento existente con una prueba que pase.
2. Escribí y ejecutá una prueba para el criterio antes de cambiar la lógica. Confirmá que el fallo proviene del comportamiento faltante y registrá el resultado. Ante un error de entorno, resolvelo o declará el bloqueo.
3. Implementá el mínimo cambio que resuelva el criterio y verificá el punto de entrada habitual. Para APIs externas, usá un doble local que represente el contrato. Cubrí los errores y efectos parciales que surjan de la spec.
4. Corré la prueba focalizada y las pruebas relevantes de regresión. Limpiá duplicaciones y nombres confusos con las pruebas en verde. Si cambia una expectativa de negocio, tratala como un cambio de alcance.
5. Entregá criterio, evidencia del rojo y del verde, regresiones ejecutadas y verificaciones pendientes. Aplicá la regla de auditoría de AGENTS.md antes de cada comando.

Para escoger el nivel de prueba, consultá [testing](../../../guias/testing.md).
