# Resumen ejecutivo: <nombre del proyecto>

> Una página para quien decide, no para quien programa. Sin jerga: cada número técnico se traduce a lo que
> significa para el negocio. Si algo no se pudo medir, se dice.

**Cliente / área:**   **Fecha:**   **Estado:** piloto | en producción | propuesta

## 1. El problema

Qué pasaba antes, en una o dos oraciones, con un dato concreto.
Ejemplo: *"El equipo de soporte tarda en promedio 12 minutos en encontrar la política que aplica a cada caso."*

## 2. Qué construimos

Qué hace el sistema, en una oración y sin nombres de tecnologías.
Ejemplo: *"Un asistente que responde preguntas sobre las políticas internas citando el documento de origen."*

## 3. Resultados

| Lo que medimos | Resultado | Qué significa |
|---|---|---|
| Encuentra la fuente correcta | 27 de 30 preguntas de prueba | 9 de cada 10 consultas llegan con la información correcta |
| Inventa respuestas | 0 de 5 preguntas sin respuesta en los documentos | ante lo que no sabe, dice que no sabe |
| Tiempo de respuesta | 3 s típico, 6 s en el peor 5 % | |
| Costo por consulta | USD 0,00X | ~USD XX por mes con el volumen actual |

**Cómo se midió:** con N preguntas de prueba revisadas por el cliente. Con muestras chicas los porcentajes
cambian mucho con un solo caso.

## 4. Costos

| Concepto | Mensual estimado | Supuesto |
|---|---|---|
| Modelos de IA (uso) | | X consultas por día |
| Base de datos / infraestructura | | |
| Mantenimiento | | horas por mes |

## 5. Riesgos y cómo los cubrimos

| Riesgo | Impacto | Mitigación |
|---|---|---|
| Responde algo incorrecto con seguridad | | cita la fuente; revisión humana en casos críticos |
| Datos sensibles expuestos | | |
| Costo que se dispara | | tope de consumo por usuario |

## 6. Próximos pasos

1. Qué se hace ahora, con fecha y responsable.
2. Qué decisión necesitamos del cliente.
