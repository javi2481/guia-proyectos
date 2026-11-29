# Seguridad: lo mínimo que todo proyecto tiene que cumplir

Objetivo: que nada sensible quede expuesto y que lo que se publica sea lo mínimo necesario.

Antes de diseñar una operación, identificá qué recurso se protege, quién puede actuar y dónde se comprueba el permiso. El permiso se valida en el componente que controla el acceso o ejecuta el efecto, no solo en la interfaz.

## 1. Secretos

- **Nunca en el repositorio ni en la imagen:** tokens, contraseñas, API keys, credenciales de nube.
- **Por variables de entorno o archivos locales ignorados por Git** (`.env`, `config.local`). El repo puede tener un `.env.example` con los nombres, nunca con valores.
- **En CI, como secrets del proveedor** (por ejemplo, GitHub Actions secrets), referenciados por nombre.
- **Un secreto que se expuso** (pegado en un chat, en un log, en un commit) **se rota**: se revoca y se genera uno nuevo. Borrar el commit no alcanza.
- **Escaneo automático de secretos** en pre-commit y en el CI (por ejemplo `gitleaks` o `trufflehog`), que también revise el historial antes de publicar un repo.

## 2. Datos

- **Logs y archivos de salida sin datos personales** que no hagan falta (emails, documentos, direcciones, tarjetas). Para trazar, un id técnico (`request_id`).
- **Toda entrada externa se valida** en la frontera: tipos, rangos, largos y valores permitidos. Un dato inválido da un error controlado (por ejemplo, 400 o 422), no una excepción sin manejar.
- **Nada de armar consultas ni comandos pegando texto del usuario:** consultas parametrizadas para la base, listas de argumentos para procesos, escape al renderizar HTML.
- **Los datos y backups** viven en un lugar con acceso controlado. Sus credenciales, en archivos locales ignorados o en el gestor de secretos.

## 3. Contenedores (si el proyecto los usa)

- **Imagen mínima:** solo lo que necesita correr el servicio. Sin herramientas de desarrollo ni tests.
- **Usuario sin privilegios** (`USER` en el Dockerfile), no `root`.
- **Versiones fijas** de la imagen base y de los servicios auxiliares (`postgres:16.4`, no `latest`).
- **`.dockerignore`** que excluya `.git`, entornos y dependencias locales, datos, credenciales y artefactos.
- **Servicios auxiliares** (bases de datos, paneles) con contraseñas propias por variable de entorno; nunca las de fábrica fuera de la máquina local.

## 4. Dependencias

- **Versiones fijas con lockfile** y pocas dependencias (menos código de terceros, menos superficie de ataque).
- **Revisión automática de vulnerabilidades** (Dependabot, Renovate o el auditor del ecosistema: `npm audit`, `pip-audit`, `cargo audit`, `govulncheck`).
- **No instalar paquetes de origen dudoso** ni correr scripts de internet sin leerlos. Revisá el nombre: los paquetes con nombres parecidos a uno conocido son una trampa común.

## 5. Servicio

- **Endpoints sin autenticación**, solo si es una decisión consciente y documentada (por ejemplo, un servicio interno o de práctica). Si se expone a internet, lleva autenticación.
- **Errores sin detalles internos** hacia el cliente (sin trazas, rutas ni consultas). El detalle va al log.
- **Un chequeo de salud** (`/health` o equivalente) que diga si el servicio está realmente listo (por ejemplo, 503 si no hay conexión a la base), no solo si el proceso está vivo.

## Checklist antes de publicar o hacer push

- [ ] Ningún secreto en el diff, el historial ni la imagen (el escáner pasa).
- [ ] `.gitignore` (y `.dockerignore`, si aplica) cubren credenciales, datos y entornos.
- [ ] Logs sin datos personales innecesarios.
- [ ] Entradas externas validadas y sin consultas armadas a mano.
- [ ] Imagen sin root y sin herramientas de desarrollo.
