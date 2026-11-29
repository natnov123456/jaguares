# 🐯 Fundación Unión de los Jaguares — Plataforma Web Integral

Sistema completo (Backend + Frontend + Base de Datos) para la gestión institucional y de actividades de la **Fundación Unión de los Jaguares** (La Paz, Bolivia).

Implementa los 10 requisitos funcionales (RF) y 5 requisitos no funcionales (RNF) especificados en el **Documento 2 — SRS**, siguiendo la arquitectura de 4 capas definida en el **Documento 3 — Modelo C4**.

---

## 🛠 Tecnologías Utilizadas

### Backend
- **Framework:** ASP.NET Core 10 (C#)
- **Base de Datos:** PostgreSQL 15+
- **ORM:** Entity Framework Core 10 + Npgsql
- **Seguridad:** JWT (JSON Web Token) + BCrypt
- **Documentación:** Swagger / OpenAPI

### Frontend
- **Librería:** React 19
- **Empaquetador:** Vite
- **Enrutamiento:** React Router DOM v6
- **Peticiones HTTP:** Axios
- **Estilos:** CSS Puro (Diseño responsivo sin dependencias externas)

---

## 🏗 Arquitectura del Proyecto

El proyecto está dividido en dos grandes bloques: el **Backend** (Modelo C4) y el **Frontend** (React).

```text
FundacionJaguares/
├── backend/                             # API ASP.NET Core (Modelo C4, 4 capas)
│   ├── FundacionJaguares.slnx           # Solución .NET
│   └── src/
│       ├── FundacionJaguares.Api            # Controladores y Swagger
│       ├── FundacionJaguares.Application    # DTOs y Lógica de Negocio (Services)
│       ├── FundacionJaguares.Infrastructure # DbContext, Repositorios y Adaptadores
│       └── FundacionJaguares.Domain         # Entidades puras
├── frontend/                            # Aplicación React 19
│   └── src/
│       ├── pages                        # Vistas (Públicas, Admin, Voluntario)
│       ├── components                   # Navbar, ProtectedRoute
│       ├── context                      # Autenticación (AuthContext)
│       └── services                     # Conexión API (Axios)
├── db/                                  # Scripts SQL (schema + seed)
├── docs/                                # Documentos del proyecto en PDF (manuales, despliegue, pruebas, cierre)
├── modelos/                             # C4 (N1-N3), ADRs, UML (clases + 3 secuencias), modelo ER y matriz de trazabilidad
└── tools/
    ├── datos-demo/                      # Cargador de datos de prueba para demostraciones
    └── documentos-pdf/                  # Fuentes de los documentos y generador de los PDF
```

---

## 🚀 Guía de Instalación y Ejecución

Sigue estos pasos para levantar el proyecto en tu máquina local.

### 1. Requisitos Previos
- [.NET SDK 10](https://dotnet.microsoft.com/download/dotnet)
- [PostgreSQL 15+](https://www.postgresql.org/download/)
- [Node.js 20+](https://nodejs.org/) (para el frontend)

### 2. Configurar la Base de Datos
Abre una terminal y ejecuta:
```powershell
# Crear la base de datos
psql -U postgres -c "CREATE DATABASE fundacion_jaguares;"

# Ejecutar el script de tablas (está en la carpeta db/)
psql -U postgres -d fundacion_jaguares -f db/01_schema.sql

# Cargar los usuarios de prueba (ver tabla de credenciales más abajo)
psql -U postgres -d fundacion_jaguares -f db/02_seed_usuarios.sql

# Scripts de las historias nuevas (idempotentes: se pueden volver a ejecutar)
psql -U postgres -d fundacion_jaguares -f db/03_jag32_inscripciones_evento_qr.sql
psql -U postgres -d fundacion_jaguares -f db/04_jag40_transparencia.sql
psql -U postgres -d fundacion_jaguares -f db/05_jag73_galeria_albumes.sql
psql -U postgres -d fundacion_jaguares -f db/06_jag74_institucional_contacto.sql
psql -U postgres -d fundacion_jaguares -f db/07_fuj115_plantillas_certificado.sql
psql -U postgres -d fundacion_jaguares -f db/08_fuj116_comprobante_donacion.sql
psql -U postgres -d fundacion_jaguares -f db/09_fuj117_campanas_donacion.sql
psql -U postgres -d fundacion_jaguares -f db/10_fuj111_lista_espera.sql
psql -U postgres -d fundacion_jaguares -f db/11_fuj118_asignaciones_voluntario.sql
psql -U postgres -d fundacion_jaguares -f db/12_fuj120_encuestas_satisfaccion.sql
psql -U postgres -d fundacion_jaguares -f db/13_jag38_recordatorios.sql
psql -U postgres -d fundacion_jaguares -f db/14_asistencia_cursos.sql
psql -U postgres -d fundacion_jaguares -f db/15_fuj122_usuarios_roles.sql
psql -U postgres -d fundacion_jaguares -f db/16_fuj124_exportaciones.sql
psql -U postgres -d fundacion_jaguares -f db/17_fuj125_auditoria_donaciones.sql
psql -U postgres -d fundacion_jaguares -f db/18_horas_por_horario.sql
psql -U postgres -d fundacion_jaguares -f db/19_registro_actividad_y_consentimientos.sql
```

> Si ya tenías la base creada, basta con ejecutar los scripts `03_...` en adelante que te falten.

> Si `psql` no se reconoce en Windows, usa la ruta completa: `& "C:\Program Files\PostgreSQL\16\bin\psql.exe" ...` (ajusta la versión), o ejecuta los scripts desde el Query Tool de pgAdmin.

*(Nota: Si el script falla por un error de BOM, ejecuta manualmente `CREATE EXTENSION IF NOT EXISTS "uuid-ossp";` y luego vuelve a correr el script).*

### 3. Configurar el Backend
`appsettings.json` usa por defecto `Port=5432` y `Password=postgres`. Si tu PostgreSQL usa otra contraseña o puerto, **no edites `appsettings.json`** (se subiría tu contraseña al repositorio). Guárdala solo en tu máquina con *user-secrets*:
```powershell
cd backend/src/FundacionJaguares.Api
dotnet user-secrets set "ConnectionStrings:Default" "Host=localhost;Port=5432;Database=fundacion_jaguares;Username=postgres;Password=TU_CONTRASEÑA"
```
*Se ejecuta una sola vez; el backend la usa automáticamente al correr en modo desarrollo.*

**Enlaces en los correos.** Las encuestas de satisfacción se envían con un enlace al frontend (`App:FrontendUrl`, por defecto `http://localhost:5173`). En producción configúralo con la dirección pública: `dotnet user-secrets set "App:FrontendUrl" "https://tu-dominio"`.

**Correo (opcional).** Sin configuración, los correos (confirmaciones, formulario de contacto) **no se envían**: solo se escriben en la consola del backend, lo cual alcanza para desarrollar. Para enviarlos de verdad, configura un servidor SMTP con *user-secrets* (por ejemplo, Gmail con una contraseña de aplicación):
```powershell
cd backend/src/FundacionJaguares.Api
dotnet user-secrets set "Smtp:Host" "smtp.gmail.com"
dotnet user-secrets set "Smtp:Puerto" "587"
dotnet user-secrets set "Smtp:Usuario" "cuenta@gmail.com"
dotnet user-secrets set "Smtp:Password" "CONTRASEÑA_DE_APLICACION"
dotnet user-secrets set "Smtp:Remitente" "cuenta@gmail.com"
# Correo que recibe las consultas si la Directora no cargó uno en "Quiénes somos"
dotnet user-secrets set "Contacto:EmailDestino" "contacto@jaguares.org"
```

**Archivos subidos.** Las fotos de la galería se guardan en `backend/src/FundacionJaguares.Api/wwwroot/uploads/` (no se suben al repositorio) y la API las sirve en `http://localhost:5055/uploads/...`. Para usar otra carpeta: `dotnet user-secrets set "Almacenamiento:RutaLocal" "D:\ruta\uploads"`.

### 4. Ejecutar el Backend (Terminal 1)
```powershell
cd backend
dotnet restore
dotnet run --project src/FundacionJaguares.Api
```
*La API correrá en: `http://localhost:5055`*
*Swagger estará disponible en: `http://localhost:5055/swagger`*

### 5. Ejecutar el Frontend (Terminal 2)
Abre una **nueva** terminal y ejecuta:
```powershell
cd frontend
npm install
npm run dev
```
*La página web se abrirá en: `http://localhost:5173`*

### 6. Pruebas automáticas y cobertura (RNF-05)
El backend tiene pruebas unitarias y de integración en `backend/tests/FundacionJaguares.Tests` (xUnit).
Las de integración levantan la API completa contra **PostgreSQL real**: cada ejecución crea una base temporal
`jaguares_test_xxxx` con los scripts de `db/` y la **borra al terminar**, así que tu base `fundacion_jaguares` no se toca.

```powershell
cd backend
# Solo si tu PostgreSQL no usa la contraseña "postgres" (se guarda solo en esta terminal):
$env:JAGUARES_TEST_PG = "Host=localhost;Port=5432;Username=postgres;Password=TU_CONTRASEÑA"

dotnet test                      # ejecuta todas las pruebas
.\tests\cobertura.ps1            # pruebas + porcentaje de cobertura (falla si baja de 70 %)
```
También corren solas en GitHub Actions en cada push y pull request (`.github/workflows/backend-tests.yml`).

### 7. Ejecutar con Docker: dos microservicios separados
El proyecto corre en **dos contenedores independientes**, cada uno con su propia imagen y su propio puerto:

| Microservicio | Contenedor | Dirección | Imagen |
|---|---|---|---|
| Frontend (React + nginx) | `jaguares_front` | http://localhost:3000 | `frontend/Dockerfile` |
| Backend (API ASP.NET Core 10) | `jaguares_backend` | http://localhost:8080 (salud: `/health/live`) | `backend/Dockerfile` |

La base de datos no va en un contenedor: el backend se conecta a la que indique `DB_CONEXION` en el archivo `.env`
(PostgreSQL en la nube o el de tu computadora). Si se deja vacío, usa la base local `fundacion_jaguares_docker`.

```powershell
copy .env.example .env           # completa DB_CONEXION y JWT_SECRET
docker compose up -d --build     # compila y levanta los dos microservicios
docker compose ps                # estado de cada uno
docker compose logs -f backend   # registro de un solo microservicio
docker compose up -d --build frontend   # actualizar solo uno
docker compose down              # detenerlos
```
El despliegue en el servidor con HTTPS (Caddy, respaldos, monitoreo) está en `deploy/docker-compose.prod.yml`.

### 8. Seguridad
| Tema | Cómo se protege |
|---|---|
| Contraseñas | Hash **BCrypt**; mínimo 8 caracteres con letras y números; nadie puede ver ni cambiar la contraseña de otra persona |
| Inicio de sesión | Token JWT firmado que vence en 60 min; la cuenta desactivada o con rol cambiado pierde el acceso al instante; **5 intentos fallidos bloquean la cuenta 15 min** (20 bloquean la IP) y se avisa por correo a la Dirección; tiempo de respuesta igual exista o no el correo |
| Límites | Inicio de sesión (10/min por IP), registro (10/h), recuperar contraseña, contacto, donación y encuestas con límite por IP |
| Formularios | Todo se valida en el servidor (no se confía en el navegador) |
| Base de datos | Solo consultas parametrizadas (EF Core). La API usa el usuario `jaguares_app` (`db/20_rol_aplicacion.sql`): no puede borrar tablas, desactivar triggers ni modificar el registro de actividad, los consentimientos ni la auditoría. Conexión cifrada (SSL) a Neon |
| XSS | React escapa todo el texto; política **CSP** que solo permite scripts propios; la API responde con `default-src 'none'` |
| Cabeceras | HSTS, X-Frame-Options DENY, nosniff, Referrer-Policy, Permissions-Policy; sin cabecera `Server` |
| HTTPS | Render y Caddy sirven solo HTTPS; la API redirige a HTTPS (`Seguridad__ForzarHttps`) |
| Rutas de administración | Cada endpoint exige el rol en el servidor (`[Authorize(Roles=...)]`); el menú del panel solo es comodidad |
| CORS | Solo el frontend publicado (`App__FrontendUrl`) puede llamar a la API desde el navegador |
| Claves | Ninguna clave en el navegador ni en el repositorio: van en variables de entorno de Render o en `.env` (ignorado por git) |
| Vigilancia | *Panel → Gestión → Registro de actividad*: resumen de las últimas 24 h (intentos fallidos, bloqueos, accesos denegados, IPs y cuentas sospechosas) y filtro "Sospechosos" |
| Swagger | Solo en desarrollo |

La sesión se guarda en el navegador como token (no en cookies), así que no hay cookies de sesión que robar ni ataques CSRF; el riesgo de XSS se cubre con la CSP y el vencimiento corto del token.

---

## 🔐 Roles y Credenciales de Prueba

El sistema cuenta con 3 portales diferentes según el rol del usuario. Estos usuarios se crean con el script `db/02_seed_usuarios.sql` (se puede volver a ejecutar sin problema: restablece las contraseñas):

| Rol | Nombre | Email | Password | Inicio tras login |
|-----|--------|-------|----------|-------------------|
| **DIRECTORA** | María Directora | `directora@jaguares.org` | `Admin123!` | `/admin` |
| **DOCENTE** | Carlos Docente | `docente@jaguares.org` | `Docente123!` | `/admin` |
| **ENCARGADO_EVENTOS** | Elena Encargada | `eventos@jaguares.org` | `Eventos123!` | `/admin` |
| **VOLUNTARIO** | Valeria Voluntaria | `voluntario@example.com` | `Vol123!` | `/voluntario` |
| **PARTICIPANTE** | Juan Pérez | `juan@example.com` | `Juan123!` | `/mi-cuenta` |

El cargador de **datos de prueba** (`tools/datos-demo`) agrega además las cuentas `contador@jaguares.org` / `Contador123!`, `coordinacion@jaguares.org` / `Coord123!` y 18 participantes, y llena todos los módulos con datos de seis meses para demostraciones (ver `docs/datos-de-prueba.pdf`):

```powershell
cd tools/datos-demo
npm install
node cargar-datos-demo.mjs --api http://localhost:5055 --db "postgresql://postgres:postgres@localhost:5432/fundacion_jaguares"
```

### Matriz de permisos

| Funcionalidad | Visitante | Participante | Voluntario | Docente | Encargado eventos | Directora |
|---|:-:|:-:|:-:|:-:|:-:|:-:|
| Ver cursos, noticias, verificar certificado, donar en línea | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Inscribirse / cancelar inscripción a cursos | — | ✅ | ✅ | — | — | — |
| Mis cursos y mis certificados (`/mi-cuenta`) | — | ✅ | ✅ | — | — | — |
| Portal de voluntario: historial de participaciones | — | — | ✅ | — | — | — |
| Crear cursos | — | — | — | ✅ | — | ✅ |
| Ver inscritos y finalizar curso (emite certificados) | — | — | — | Solo sus cursos | — | Todos |
| Crear eventos | — | — | — | — | ✅ | ✅ |
| Registro de voluntarios y sus actividades | — | — | — | — | ✅ | ✅ |
| Asignar voluntarios a actividades y registrar horas | — | — | — | — | ✅ | ✅ |
| Registrar donaciones en efectivo | — | — | — | — | ✅ (ve solo lo que registró) | ✅ |
| Reporte financiero mensual (RF-06) | — | — | — | — | — | ✅ |
| Ver resultados de encuestas de satisfacción | — | — | — | Sus cursos | Eventos | Todas |
| Publicar noticias | — | — | — | — | — | ✅ |

Los permisos de la interfaz están centralizados en `frontend/src/config/permisos.js` (navbar, rutas y panel se arman desde ahí) y deben coincidir con los `[Authorize(Roles = ...)]` de los controladores, que son los que realmente protegen los datos. Un usuario con `activo = false` no puede iniciar sesión.

*(También puedes registrar usuarios nuevos desde la web o Swagger; quedan como `PARTICIPANTE` y el rol se cambia con SQL: `UPDATE usuarios SET rol='DIRECTORA' WHERE email='...';`)*

---

## 🌐 Módulos del Frontend (Vistas)

### Sitio Público (Landing Page)
- **Inicio:** Información de la fundación, estadísticas y noticias.
- **Cursos:** Listado de talleres con control de cupos en tiempo real. Si un curso está lleno, el participante se une a la **lista de espera** y queda inscrito automáticamente (con aviso por email) cuando alguien cancela. Solo se puede inscribir a cursos que empiezan **hoy o más adelante**: los que ya comenzaron muestran "Ya comenzó · inscripciones cerradas".
- **Verificar Certificado:** Búsqueda pública por código para validar autenticidad.
- **Donaciones:** Pasarela para donar en línea (QR, transferencia o tarjeta).
- **Voluntariado:** Formulario público para postularse como voluntario.
- **Encuesta (`/encuesta/:token`):** Enlace personal que llega por email al terminar una actividad; 3 a 5 preguntas, se responde una sola vez sin iniciar sesión.
- **Contraseñas:** en *Iniciar sesión* está **¿Olvidaste tu contraseña?**, que envía al correo un enlace (1 hora, un solo uso) para definir una nueva. Con la sesión iniciada, *menú de cuenta → Cambiar mi contraseña*. Solo la propia persona puede cambiar su contraseña.

### Mi panel (`/mi-cuenta`) — Participante y Voluntario
- **Resumen:** cursos en marcha, próximos eventos, actividades completadas, certificados y lugares en lista de espera.
- **Próximas actividades:** cursos y eventos inscritos; se pueden cancelar (el cupo pasa a la lista de espera o queda libre) y ver el QR de ingreso a eventos.
- **Historial:** actividades pasadas con su resultado (asistió / no asistió / certificado emitido).
- **Certificados:** descarga del PDF (se genera al momento si el certificado es anterior a las plantillas) y código de verificación.
- **Lista de espera y donaciones:** posición en cada cola y comprobantes de donación.

### Portal de Administración (`/admin`) — cada rol ve solo sus secciones
- **Panel:** Tarjetas de las secciones permitidas para el rol.
- **Mis cursos:** Cursos con inscritos/cupo y botón "Finalizar y certificar" (docente: solo los suyos), que también envía la encuesta de satisfacción.
- **Encuestas:** Promedio de satisfacción, resultados por pregunta y comentarios (sin nombres) de cada actividad. Directora: todas; docente: sus cursos; encargado: eventos.
- **Eventos:** Listado (incluye los ya realizados) y creación de eventos. Al terminar, **Cerrar asistencia** finaliza el evento y envía la encuesta de satisfacción a quienes asistieron.
- **Voluntarios:** Registro único con historial de actividades y total de horas aportadas.
- **Asignaciones:** Asignar voluntarios a eventos o cursos publicados (cada uno recibe un aviso por email/WhatsApp) y registrar sus horas cuando la actividad termina; las horas se suman a su historial.
- **Donaciones:** La directora ve el reporte mensual con selector de mes; el encargado registra efectivo y ve sus registros.
- **Noticias:** Editor para publicar novedades en el sitio público.

### Portal del Voluntario (`/voluntario`)
- **Dashboard:** Próximas asignaciones, historial de participaciones con horas, total de horas aportadas y acceso a sus cursos.
- **Mis Certificados:** Certificados obtenidos en cursos.

---

## 🔌 Documentación de la API (Endpoints)

Todos los endpoints están documentados en Swagger. Aquí un resumen:

| Módulo | Endpoints Principales |
|--------|-----------------------|
| **Auth** | `POST /registro`, `POST /login` |
| **Cursos** | `GET /`, `POST /`, `GET /gestion`, `GET /mis-inscripciones`, `POST /{id}/inscribir`, `DELETE /{id}/inscripcion`, `POST /{id}/finalizar`, `GET /mi-lista-espera`, `POST/DELETE /{id}/lista-espera`, `GET /{id}/lista-espera` (docente/directora) |
| **Eventos** | `GET /`, `POST /`, `POST /{id}/asistencia`, `POST /{id}/inscribir`, `DELETE /{id}/inscripcion`, `GET /mis-inscripciones`, `POST /{id}/checkin` |
| **Certificados** | `GET /verificar/{codigo}` (Público), `GET /mios`, `GET /{id}/pdf` (dueño), `GET/POST /plantillas`, `PUT/DELETE /plantillas/{id}`, `POST/DELETE /plantillas/{id}/imagenes/{campo}`, `GET /plantillas/{id}/vista-previa` |
| **Participante** | `GET /panel` (cursos y eventos próximos/pasados, certificados y lista de espera) |
| **Donaciones** | `POST /`, `POST /en-linea`, `GET /mis-registros`, `GET /mias`, `GET /{id}/comprobante`, `GET /reporte/{anio}/{mes}` (solo Directora) |
| **Campañas** | `GET /` (Público), `GET /admin`, `POST /`, `PUT /{id}` (solo Directora) |
| **Voluntarios** | `POST /postular`, `GET /` (con historial y horas), `GET /mi-historial`, `POST /{id}/participaciones`, `GET /actividades-asignables`, `GET/POST /asignaciones`, `DELETE /asignaciones/{id}`, `PUT /asignaciones/{id}/horas`, `GET /mis-asignaciones` |
| **Encuestas** | `GET/POST /responder/{token}` (público), `GET /mis-pendientes`, `GET /`, `GET /{id}`, `GET /preguntas-por-defecto`; se crean con `POST /Eventos/{id}/cerrar-asistencia` y `POST /Cursos/{id}/finalizar` |
| **Contenido** | `GET /noticias`, `POST /noticias`, `GET /galeria` |

---

## 📊 Trazabilidad SRS (Historias de Usuario)

| Key | Título | RF | Puntos | Estado |
|-----|--------|----|--------|--------|
| **JAG-15** | Inscripción a curso con control de cupos | RF-01 | 5 | ✅ Done |
| **JAG-16** | Registro de asistencia a evento | RF-02 | 5 | ✅ Done |
| **JAG-17** | Emisión automática de certificado | RF-03 | 8 | ✅ Done |
| **JAG-18** | Verificación pública de certificado | RF-04 | 3 | ✅ Done |
| **JAG-19** | Registro de donación | RF-05 | 5 | ✅ Done |
| **JAG-20** | Reporte financiero mensual | RF-06 | 5 | ✅ Done |
| **JAG-21** | Registro único de voluntarios | RF-07 | 3 | ✅ Done |
| **JAG-22** | Publicación de noticias institucionales | RF-08 | 3 | ✅ Done |
| **JAG-23** | Donación en línea (QR/pasarela) | RF-09 | 8 | ✅ Done |
| **JAG-24** | Notificación automática de confirmación | RF-10 | 3 | ✅ Done |

**Total:** 48 Story Points.

---

## 👩‍💻 Autor

**Natalia** — Proyecto de Ingeniería de Software  
Fundación Unión de los Jaguares — La Paz, Bolivia  
Septiembre 2026

**Repositorio:** [https://github.com/Ro-Nel/Union-de-los-Jaguares](https://github.com/Ro-Nel/Union-de-los-Jaguares)

---

## 📚 Documentos del Proyecto
Todos en PDF en la carpeta [`docs/`](docs/):
- **Doc 1:** Minuta de Entrevista y Relevamiento de Requerimientos.
- **Doc 2:** Especificación de Requisitos de Software (SRS - ISO/IEC/IEEE 29148).
- **Doc 3:** Arquitectura de Software (Modelo C4).
- **Manuales** (`docs/manuales/`): manual del personal por rol, guía rápida para participantes, manual técnico y plan de capacitación.
- **Cumplimiento legal y registro de actividad** (`docs/cumplimiento-legal.pdf`): leyes aplicables, términos, privacidad, cookies, reembolsos y consentimientos.
- **Despliegue, datos iniciales, datos de prueba y disponibilidad** (`docs/`, `docs/operacion/`).
- **Pruebas y UAT** (`docs/pruebas/`, `docs/uat/`) y **cierre** (`docs/cierre/`): informe final, retrospectiva y acta.

Las fuentes editables están en `tools/documentos-pdf/fuentes/` (Markdown y los Word originales). Para regenerar los PDF después de editar una fuente: `cd tools/documentos-pdf && npm install && node generar-pdf.mjs`.