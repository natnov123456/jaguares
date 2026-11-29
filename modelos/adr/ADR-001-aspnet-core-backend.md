# ADR-001: ASP.NET Core como framework de backend

| Campo | Valor |
|---|---|
| Estado | Aceptado en el Sprint 1. La versión del runtime se actualizó en [ADR-003](ADR-003-postgresql-y-dotnet.md) |
| Fecha | 2026-10-23 |
| Requisitos | RNF-01 (rendimiento), RNF-02 (seguridad), RNF-05 (mantenibilidad) |

## Contexto
La Fundación necesita una plataforma segura y fácil de mantener a mediano plazo. El equipo de desarrollo
es pequeño y no hay mucho presupuesto para licencias ni infraestructura.

## Alternativas evaluadas
1. Node.js + Express
2. Java Spring Boot
3. ASP.NET Core

## Decisión
Usamos ASP.NET Core (C#) para el API Backend, organizado en 4 capas (Api, Application, Domain,
Infrastructure) y con Entity Framework Core como ORM.

## Justificación
- Buen rendimiento y menor consumo de recursos que Spring Boot.
- El tipado fuerte y las herramientas de .NET ayudan más a un equipo pequeño que Node.js.
- Trae de serie autenticación JWT, autorización por roles y rate limiting.
- Swagger/OpenAPI y pruebas de integración con `WebApplicationFactory` y xUnit.

## Consecuencias
- A favor: buenos tiempos de respuesta con carga y es fácil escalar con contenedores Linux.
- A favor: el tipado fuerte hace el mantenimiento más predecible.
- En contra: dependemos del ecosistema .NET y de gente que lo conozca.
