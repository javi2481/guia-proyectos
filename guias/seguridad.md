# Seguridad: lo minimo que todo proyecto tiene que cumplir

Objetivo: que nada sensible quede expuesto y que lo que se publica sea lo minimo necesario.

Antes de disenar una operacion, identifica que recurso se protege, quien puede actuar y donde se comprueba el permiso. Valida el permiso en el componente que controla el acceso o ejecuta el efecto.

## 1. Secretos

- **Nunca en el repositorio ni en la imagen:** tokens, contraseñas, API keys, credenciales de nube.
- **Por variables de entorno o archivos locales ignorados por Git** (`.env`, `config.local`). El repo puede tener un `.env.example` con los nombres, nunca con valores.
- **En CI, como secrets del proveedor** (por ejemplo, GitHub Actions secrets), referenciados por nombre.
- **Un secreto que se expuso** (pegado en un chat, en un log, en un commit, en el nombre de un secret) **se rota**: se revoca y se genera uno nuevo. Borrar el commit no alcanza.
- **Antes de publicar**, buscar el secreto en el historial y en la imagen (`git log -p | grep`, `grep -r` dentro del contenedor).

## 2. Datos

- **Logs y archivos de salida sin datos personales** que no hagan falta (ids de clientes, emails, documentos). Si se necesita trazar, se usa un id tecnico (`request_id`).
- **Los datos de entrada se validan** en la frontera (contrato de la API): tipos, rangos y valores permitidos. Un dato invalido da un error controlado (por ejemplo, 422), no una excepcion.
- **Los datos versionados** (DVC u otro) viven en un remote con acceso controlado. Las credenciales del remote, en archivos locales ignorados.

## 3. Contenedores

- **Imagen minima:** solo lo que necesita correr el servicio. Sin herramientas de desarrollo, notebooks ni tests.
- **Usuario sin privilegios** (`USER` en el Dockerfile), no `root`.
- **Versiones fijas** de la imagen base y de los servicios auxiliares (`prom/prometheus:v3.16.0`, no `latest`).
- **`.dockerignore`** que excluya `.git`, entornos virtuales, datos, credenciales y artefactos locales.
- **Servicios auxiliares** (Grafana, bases de datos) con contraseñas propias por variable de entorno; nunca las de fabrica fuera de la maquina local.

## 4. Dependencias

- **Versiones fijas** y pocas dependencias (menos codigo de terceros, menos superficie de ataque).
- **Revisar vulnerabilidades** de vez en cuando (`pip-audit`, Dependabot o equivalente).
- **No instalar paquetes de origen dudoso** ni copiar scripts de internet sin leerlos.

## 5. Servicio

- **Endpoints sin autenticacion**, solo si es una decision consciente y documentada (por ejemplo, un servicio interno o academico). Si se expone a internet, lleva autenticacion.
- **Errores sin detalles internos** hacia el cliente (sin trazas ni rutas del servidor). El detalle va al log.
- **Un `/health`** que diga si el servicio esta realmente listo (por ejemplo, 503 si falta el modelo), no solo si el proceso esta vivo.

## Checklist antes de publicar o hacer push

- [ ] Ningun secreto en el diff, el historial ni la imagen.
- [ ] `.gitignore` y `.dockerignore` cubren credenciales, datos y entornos.
- [ ] Logs sin datos personales innecesarios.
- [ ] Imagen sin root y sin herramientas de desarrollo.
