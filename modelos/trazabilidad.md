# Matriz de trazabilidad (ISO/IEC/IEEE 29148)

Relaciona cada requisito con su historia en Jira, el código que lo implementa, el script de base de datos
y la prueba automatizada que lo verifica. Sirve en los dos sentidos: para ir del requisito al código y
para saber, desde el código o un commit `feat(JAG-xx)`, a qué requisito corresponde.

- Jira: https://ucb-team-chuby.atlassian.net/browse/JAG-xx
- Commits: los mensajes llevan la clave de Jira (por ejemplo `feat(JAG-77): ...`) y se pueden buscar con `git log --grep "JAG-77"`.
- Las rutas de código son relativas a `backend/src/` y `frontend/src/`. Las pruebas están en `backend/tests/FundacionJaguares.Tests/`.

## Requisitos funcionales (Sprint 1, SRS)

| RF | HU (SRS) | Jira | MoSCoW | Backend (Controller > Service) | Frontend | BD | Prueba automatizada | CP |
|---|---|---|---|---|---|---|---|---|
| RF-01 | FUJ-101 Inscripción con control de cupos | [JAG-15](https://ucb-team-chuby.atlassian.net/browse/JAG-15) | Must | `CursosController.Inscribir` > `CursoService.InscribirAsync` > `CursoRepository.ReservarCupoAsync` | `pages/` cursos, `services/api.js` | `01_schema.sql` (cursos, inscripciones) | `Integracion/CursosTests.cs` | CP-01 |
| RF-02 | FUJ-102 Registro de asistencia a evento | [JAG-16](https://ucb-team-chuby.atlassian.net/browse/JAG-16) | Must | `EventosController` > `EventoService`, `AsistenciaService` | panel de eventos | `01_schema.sql` (asistencias_evento) | `Integracion/EventosTests.cs` | CP-02 |
| RF-03 | FUJ-103 Emisión automática de certificado | [JAG-17](https://ucb-team-chuby.atlassian.net/browse/JAG-17) | Must | `CertificadosController` > `CertificadoService`, `GeneradorCertificadoPdf` | panel del participante | `01_schema.sql` (certificados) | `Integracion/ReportesCertificadosTests.cs`, `Unitarias/ArchivosYPdfTests.cs` | CP-03 |
| RF-04 | FUJ-104 Verificación pública de certificado | [JAG-18](https://ucb-team-chuby.atlassian.net/browse/JAG-18) | Should | `CertificadosController` (verificar por código) | página pública de verificación | `certificados.codigo_unico UNIQUE` | `Integracion/CursosTests.cs`, `FlujosE2ETests.cs` | CP-04 |
| RF-05 | FUJ-105 Registro de donación | [JAG-19](https://ucb-team-chuby.atlassian.net/browse/JAG-19) | Must | `DonacionesController.Registrar` > `DonacionService.RegistrarAsync` | panel de donaciones | `01_schema.sql` (donantes, donaciones) | `Integracion/DonacionesTests.cs` | CP-05 |
| RF-06 | FUJ-106 Reporte financiero mensual | [JAG-20](https://ucb-team-chuby.atlassian.net/browse/JAG-20) | Should | `DonacionesController.Reporte`, `Reportes/ReportesFinanzas` | reportes | - | `Integracion/ReportesFinanzasTests.cs` | CP-06 |
| RF-07 | FUJ-107 Registro único de voluntarios | [JAG-21](https://ucb-team-chuby.atlassian.net/browse/JAG-21) | Should | `VoluntariosController` > `VoluntarioService` | `/admin/voluntarios` | `01_schema.sql` (voluntarios, participaciones) | `Integracion/VoluntariadoTests.cs` | CP-07 |
| RF-08 | FUJ-108 Noticias, FUJ-126 Galería | [JAG-22](https://ucb-team-chuby.atlassian.net/browse/JAG-22), [JAG-73](https://ucb-team-chuby.atlassian.net/browse/JAG-73) | Must | `ContenidoController`, `GaleriaController` > `ContenidoService`, `GaleriaService` | `/noticias`, galería | `05_jag73_galeria_albumes.sql` | `Integracion/ContenidoTests.cs` | CP-08, CP-20 |
| RF-09 | FUJ-109 Donación en línea | [JAG-23](https://ucb-team-chuby.atlassian.net/browse/JAG-23) | Should | `DonacionesController.EnLinea`, `Verificar` > `DonacionService` | página Donar | `21_verificacion_donaciones.sql` | `Integracion/VerificacionDonacionesTests.cs` | CP-09 |
| RF-10 | FUJ-110 Notificación de confirmación | [JAG-24](https://ucb-team-chuby.atlassian.net/browse/JAG-24) | Could | `Infrastructure/Adapters/EmailAdapter`, `PlantillasCorreo` | - | `notificaciones_log` | `Integracion/CursosTests.cs` (correos capturados) | CP-10 |

## Historias de mejora (Sprints 2 y 3)

| HU | Jira | MoSCoW | Backend | BD | Prueba automatizada |
|---|---|---|---|---|---|
| FUJ-111 Lista de espera | [JAG-30](https://ucb-team-chuby.atlassian.net/browse/JAG-30) | Should | `CursoService` (lista de espera), `ListaEsperaRepository` | `10_fuj111_lista_espera.sql` | `CursosTests.cs` |
| FUJ-112 Panel del participante | [JAG-31](https://ucb-team-chuby.atlassian.net/browse/JAG-31) | Should | `ParticipanteController` > `ParticipanteService` | - | `CursosTests.cs`, `EventosTests.cs` |
| FUJ-113 Check-in con QR | [JAG-32](https://ucb-team-chuby.atlassian.net/browse/JAG-32) | Should | `EventosController` > `AsistenciaService` | `03_jag32_inscripciones_evento_qr.sql` | `EventosTests.cs` |
| FUJ-114 Calendario público | [JAG-33](https://ucb-team-chuby.atlassian.net/browse/JAG-33) | Could | `ActividadesController` > `ActividadService` | - | `EventosTests.cs` |
| FUJ-115 Plantillas de certificado | [JAG-34](https://ucb-team-chuby.atlassian.net/browse/JAG-34) | Should | `PlantillaService` | `07_fuj115_plantillas_certificado.sql` | `ContenidoTests.cs`, `CursosTests.cs` |
| FUJ-116 Comprobante de donación | [JAG-35](https://ucb-team-chuby.atlassian.net/browse/JAG-35) | Should | `GeneradorComprobantePdf`, `DonacionService` | `08_fuj116_comprobante_donacion.sql` | `DonacionesTests.cs`, `ArchivosYPdfTests.cs` |
| FUJ-117 Campañas con meta | [JAG-36](https://ucb-team-chuby.atlassian.net/browse/JAG-36) | Could | `CampanasController` > `DonacionService` | `09_fuj117_campanas_donacion.sql` | `DonacionesTests.cs` |
| FUJ-118 Asignación de voluntarios y horas | [JAG-37](https://ucb-team-chuby.atlassian.net/browse/JAG-37) | Should | `VoluntariadoService` | `11_fuj118_asignaciones_voluntario.sql` | `VoluntariadoTests.cs` |
| FUJ-119 Recordatorios automáticos | [JAG-38](https://ucb-team-chuby.atlassian.net/browse/JAG-38) | Should | `RecordatorioService`, `Api/RecordatoriosWorker` | `13_jag38_recordatorios.sql` | `RecordatoriosTests.cs`, `RecordatoriosUnitTests.cs` |
| FUJ-120 Encuesta de satisfacción | [JAG-39](https://ucb-team-chuby.atlassian.net/browse/JAG-39) | Could | `EncuestasController` > `EncuestaService` | `12_fuj120_encuestas_satisfaccion.sql` | `EventosTests.cs`, `FlujosE2ETests.cs` |
| FUJ-121 Transparencia | [JAG-40](https://ucb-team-chuby.atlassian.net/browse/JAG-40) | Could | `TransparenciaController` > `TransparenciaService` | `04_jag40_transparencia.sql` | `DonacionesTests.cs` |
| FUJ-122 Usuarios y roles | [JAG-69](https://ucb-team-chuby.atlassian.net/browse/JAG-69) | Must | `UsuariosController` > `UsuarioService`, `AuthService` | `15_fuj122_usuarios_roles.sql`, `20_rol_aplicacion.sql` | `UsuariosTests.cs`, `UsuariosUnitTests.cs` |
| FUJ-123 Panel de indicadores | [JAG-70](https://ucb-team-chuby.atlassian.net/browse/JAG-70) | Should | `IndicadoresController` > `IndicadorService` (con Redis) | - | `IndicadoresTests.cs` |
| FUJ-124 Exportación de reportes | [JAG-71](https://ucb-team-chuby.atlassian.net/browse/JAG-71) | Should | `ReportesController` > `ReporteService` | `16_fuj124_exportaciones.sql` | `Reportes*Tests.cs`, `ReportesUnitTests.cs` |
| FUJ-125 Bitácora de auditoría | [JAG-72](https://ucb-team-chuby.atlassian.net/browse/JAG-72) | Should | `AuditoriaController` > `AuditoriaService` | `17_fuj125_auditoria_donaciones.sql` | `AuditoriaTests.cs` |
| FUJ-126 Galería multimedia | [JAG-73](https://ucb-team-chuby.atlassian.net/browse/JAG-73) | Must | `GaleriaController` > `GaleriaService`, `ProcesadorImagen` | `05_jag73_galeria_albumes.sql` | `ContenidoTests.cs` |
| FUJ-127 Contacto y Quiénes somos | [JAG-74](https://ucb-team-chuby.atlassian.net/browse/JAG-74) | Could | `InstitucionalController`, `ContactoController` > `ContactoService` | `06_jag74_institucional_contacto.sql` | `ContenidoTests.cs` |

## Requisitos no funcionales

| RNF | Jira | Implementación o evidencia | Verificación |
|---|---|---|---|
| RNF-01 Rendimiento (95 % en 2 s o menos, 200 usuarios) | [JAG-25](https://ucb-team-chuby.atlassian.net/browse/JAG-25) | Caché Redis de indicadores, reserva atómica de cupos | `docs/pruebas/reporte-regresion.pdf` |
| RNF-02 Seguridad (JWT de máximo 60 min, BCrypt, OWASP) | [JAG-26](https://ucb-team-chuby.atlassian.net/browse/JAG-26) | `Api/Seguridad.cs`, `AuthService`, rate limiting | `SeguridadTests.cs`, `AuthTests.cs` |
| RNF-03 Usabilidad (inscripción en 3 min o menos) | [JAG-27](https://ucb-team-chuby.atlassian.net/browse/JAG-27) | Flujo de inscripción en 1 clic | `docs/uat/rnf03-prueba-usabilidad-inscripcion.pdf` |
| RNF-04 Disponibilidad de al menos 99.5 % | [JAG-28](https://ucb-team-chuby.atlassian.net/browse/JAG-28) | `/health/live`, Uptime Kuma, respaldos | `SaludTests.cs`, `docs/operacion/disponibilidad-rnf04.pdf` |
| RNF-05 Mantenibilidad (cobertura de al menos 70 %) | [JAG-29](https://ucb-team-chuby.atlassian.net/browse/JAG-29) | CI `.github/workflows/backend-tests.yml` exige cobertura | `backend/tests/cobertura.ps1` |
