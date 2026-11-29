# ADR-003: PostgreSQL como base de datos y actualización a .NET 10

| Campo | Valor |
|---|---|
| Estado | Aceptado en el Sprint 3. Reemplaza SQL Server (planteado en el Documento 3) y actualiza el ADR-001 |
| Fecha | 2026-11-11 |
| Requisitos | RNF-04 (disponibilidad), RNF-05 (mantenibilidad) y el presupuesto de la Fundación |

## Contexto
En el Documento 3 (Sprint 1) habíamos planteado SQL Server y ASP.NET Core 8. Al preparar el despliegue
(JAG-77) y la integración continua (JAG-29) nos encontramos con tres problemas:

1. Costo: la Fundación es una ONG y no tiene presupuesto para licencias ni hosting Windows. SQL Server en
   la nube se paga cada mes y la edición Express limita la base a 10 GB, sin un servicio gestionado gratuito.
2. Despliegue en contenedores Linux: el hosting que elegimos (Render con base gestionada en Neon, o
   `docker-compose.prod.yml`) ofrece PostgreSQL gestionado gratis y con respaldos.
3. CI en GitHub Actions: las pruebas de integración necesitan una base real en cada push y el servicio
   `postgres:16` arranca en segundos en `ubuntu-latest`.

## Alternativas evaluadas
1. SQL Server 2022 (Azure SQL o contenedor `mssql`): encaja con el diseño original, pero tiene costo
   mensual y necesita al menos 2 GB de memoria.
2. PostgreSQL 16: gratuito, gestionado en Neon/Render, ACID completo y `JSONB` para la bitácora.
3. MySQL 8: gratuito, pero con menos soporte para tipos que usa el diseño (`JSONB`, `UUID` nativo).

## Decisión
- Usamos PostgreSQL 16 con EF Core y Npgsql. El esquema del Documento 3 se mantiene (mismas tablas,
  PK/FK, índices y transacciones); solo cambia el dialecto SQL de los scripts `db/*.sql`.
- El backend sigue en ASP.NET Core, pero pasa a .NET 10 (LTS), que reemplaza a .NET 8 como versión con
  soporte extendido. El código de .NET 8 compila sin cambios de arquitectura.

## Consecuencias
- A favor: no pagamos licencias ni infraestructura de base de datos.
- A favor: las pruebas de integración corren contra una base real en cada push (RNF-05).
- A favor: respaldos automáticos y restauración probada (`deploy/scripts/respaldo.sh`, `probar-restauracion.sh`).
- En contra: los scripts DDL no son un proyecto `.sqlproj`; se versionan como scripts numerados e
  idempotentes en `db/` y se aplican con `deploy/scripts/aplicar-scripts.sh`.
- En contra: el Documento 3 y las tareas de Jira que dicen "SQL Server / .NET 8" quedan actualizados por este ADR.
