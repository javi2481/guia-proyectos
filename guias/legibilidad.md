# Legibilidad: estructura, nombres y código limpio

Objetivo: que el proyecto se lea como un libro con índice, no como un rompecabezas.

## 1. Estructura de carpetas

- **Una carpeta, una responsabilidad.** Lo que importa es el rol; los nombres son ejemplos:

  | Rol | Ejemplo de nombre | Qué va | Qué NO va |
  |---|---|---|---|
  | Dominio | `src/`, `core/`, `domain/` | reglas del negocio, cálculos, decisiones | framework web, acceso a red o disco |
  | Entrada | `api/`, `cli/`, `web/` | endpoints, comandos, pantallas, contratos | lógica de negocio |
  | Adaptadores | `infra/`, `adapters/` | base de datos, archivos, servicios externos | reglas del negocio |
  | Herramientas manuales | `scripts/` | tareas que se corren a mano | lógica duplicada del dominio |
  | Pruebas | `tests/` | tests y sus datos chicos | datos grandes |
  | Generado al correr | `build/`, `dist/`, `logs/` | salidas, reportes (fuera de Git) | nada que haya que versionar |
  | Documentación | `docs/` | documentos largos, si hacen falta | lo que ya dice el README |

- **Si el lenguaje o el framework tiene una convención** (por ejemplo `cmd/` e `internal/` en Go, `app/` en Rails, `src/main/` en Java), se usa esa.
- **Poca profundidad.** Dos o tres niveles alcanzan. Una carpeta con un solo archivo suele sobrar.
- **La configuración de cada herramienta** (CI, linters, contenedores, monitoreo) va junta por herramienta, no mezclada con el código.

## 2. Nombres

- **El nombre dice qué hace**, sin abrir el archivo: `calcular_envio`, `exportar_facturas`, `reservas_repo`. Evitá `utils`, `helpers`, `misc`, `common`, `nueva_version`, `final2`.
- **Verbos para lo que hace algo** (`cargar_pedidos`, `validar_cupon`, `enviar_aviso`), **sustantivos para lo que es algo** (`config`, `esquemas`, `pedido`).
- **Nombres parecidos para cosas distintas, prohibido.** Si existen `pedido` y `pedidos_manager`, uno de los dos está mal nombrado.
- **Un mismo concepto, un mismo nombre** en todo el proyecto (no `cliente` en un lado y `customer_row` en otro).
- **Tests que dicen el comportamiento:** `test_cupon_vencido_no_descuenta`, `test_pedido_sin_items_da_error`. Si el proyecto tiene capas, el archivo de test lo refleja (`test_api_pedidos`, `test_dominio_envio`) o espeja la carpeta que prueba; elegí una forma y usala siempre.

## 3. Cada archivo se explica arriba

En puntos de entrada y módulos con efectos o supuestos importantes, el encabezado responde:

1. **Qué hace** (una frase).
2. **De dónde toma los datos** y **a dónde deja el resultado**.
3. **Quién lo usa** (la API, el CI, una persona a mano).
4. **Cómo se corre**, si se corre.

Ejemplo (en el lenguaje que sea, con su forma de comentar):

```text
Exportación de facturas: genera el CSV mensual para contabilidad.

Lee:  la base de pedidos (solo lectura)
Deja: salidas/facturas_AAAA-MM.csv (o --salida)
Lo usa una persona a mano, una vez por mes.

    exportar_facturas --mes 2026-11
```

## 4. Un mapa central, siempre al día

- El README tiene la sección **Estructura** (una línea por carpeta) y **Cómo funciona** (el recorrido de los datos).
- **Se actualiza en el mismo PR que agrega o mueve una pieza.** Un mapa viejo es peor que no tener mapa.

## 5. Código limpio

- **Una función, una cosa.** Si para describirla hace falta un "y", probablemente son dos.
- **Flujo visible.** El punto de entrada muestra los pasos en orden. Extraé reglas o efectos que tengan un motivo de cambio propio. Documentá unidades, restricciones y supuestos que el nombre o la firma no explican.
- **Una función se entiende sin leer su código.** Su documentación dice, en lenguaje simple, qué recibe, qué devuelve (o qué escribe) y qué pasa si algo falla. Si el comportamiento no es obvio, un ejemplo de una línea.

  ```text
  calcular_total(items, cupon = nada)
    Recibe los ítems del carrito (precio y cantidad) y un cupón opcional.
    Devuelve el total en centavos, con el descuento aplicado y sin bajar de 0.
    Si el cupón está vencido, lo ignora. Si un ítem tiene cantidad negativa, da error.
    Ejemplo: calcular_total([{precio: 1000, cantidad: 2}], "DESC10") -> 1800
  ```
- **Comentarios que explican el por qué**, no que repiten el código: `// reintento corto: el proveedor corta a los 2 s`, no `// sumo 1`.
- **Sin código muerto:** nada comentado "por las dudas", nada sin usar, ningún print de depuración. Git ya guarda la historia.
- **Sin números mágicos:** cada valor que expresa una decisión tiene un nombre y un lugar identificable (`MAXIMO_REINTENTOS = 3`).
- **Una sola fuente de verdad.** Si un dato está escrito en dos lugares, en algún momento se van a desincronizar. Si no se puede evitar, un test controla que coincidan.
- **Errores claros:** el mensaje dice qué falta y cómo arreglarlo (`Falta DATABASE_URL. Copiá .env.example a .env`).
- **Formato automático:** el formateador y el linter del lenguaje deciden el estilo, y corren en el CI. No se discute a mano lo que una herramienta resuelve.

## Checklist antes de cerrar un cambio

- [ ] Cada archivo nuevo está en la carpeta que corresponde y documenta sus supuestos o efectos relevantes.
- [ ] Los nombres dicen qué hacen y no se parecen a otros que hacen otra cosa.
- [ ] El README (Estructura / Cómo funciona / comandos) refleja el cambio.
- [ ] No quedó código muerto, comentado ni prints de prueba.
