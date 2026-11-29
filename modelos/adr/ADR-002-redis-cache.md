# ADR-002: Redis como caché

| Campo | Valor |
|---|---|
| Estado | Aceptado en el Sprint 1, implementado en el Sprint 3 (FUJ-123) |
| Fecha | 2026-10-23 |
| Requisitos | RNF-01 (95 % de las solicitudes en 2 s o menos con 200 usuarios concurrentes) |

## Contexto
Algunas consultas se repiten mucho y son pesadas (panel de indicadores, listados de actividades) y no
queremos que sobrecarguen la base de datos.

## Alternativas evaluadas
1. Sin caché, consultando directo a la base de datos.
2. Caché en memoria del proceso (`IMemoryCache`).
3. Redis como caché distribuida.

## Decisión
Usamos Redis como caché distribuida a través de `IDistributedCache` (`AddStackExchangeRedisCache`, en
`backend/src/FundacionJaguares.Api/Program.cs`). Si `Redis:Conexion` no está configurado, como pasa en
desarrollo local, se usa la caché en memoria con la misma interfaz.

## Consecuencias
- A favor: respuestas más rápidas y menos carga sobre la base de datos.
- A favor: la caché se comparte si hay varias instancias del backend.
- En contra: es un servicio más que desplegar y vigilar (contenedor `redis:7-alpine` en `deploy/docker-compose.prod.yml`).
- En contra: hay que cuidar la invalidación; los indicadores se guardan 10 minutos.
