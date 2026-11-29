# C4 nivel 3: componentes del API Backend

Cómo está organizado por dentro el API Backend, en 4 capas que corresponden a los proyectos de la
solución [backend/FundacionJaguares.slnx](../../backend/FundacionJaguares.slnx).

![C4 nivel 3: componentes del API Backend](../imagenes/03-componentes.png)

## Componentes por capa y requisito

| Capa | Componente | Requisitos |
|---|---|---|
| Controllers | `CursosController` > `CursoService` > `CursoRepository`, `ListaEsperaRepository` | RF-01, FUJ-111 |
| Controllers | `EventosController` > `EventoService` / `AsistenciaService` > `EventoRepository` | RF-02, FUJ-113 |
| Controllers | `CertificadosController` > `CertificadoService` / `PlantillaService` > `CertificadoRepository` | RF-03, RF-04, FUJ-115 |
| Controllers | `DonacionesController` > `DonacionService` / `AuditoriaService` > `DonacionRepository` | RF-05, RF-06, RF-09, FUJ-116, FUJ-125 |
| Controllers | `VoluntariosController` > `VoluntariadoService` > `VoluntarioRepository` | RF-07, FUJ-118 |
| Controllers | `ContenidoController` / `GaleriaController` > `ContenidoService` / `GaleriaService` > `ContenidoRepository` | RF-08, FUJ-126 |
| Adaptadores | `EmailAdapter` (todas las notificaciones) | RF-10, FUJ-119 |
| Controllers | `ReportesController` / `IndicadoresController` > `ReporteService` / `IndicadorService` (con Redis) | FUJ-123, FUJ-124 |
| Transversal | JWT y roles, BCrypt, rate limiting | RNF-02 |
