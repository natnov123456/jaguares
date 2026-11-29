# C4 nivel 2: diagrama de contenedores

Las partes que se despliegan por separado, con su tecnología y cómo se comunican entre sí
(ver [deploy/docker-compose.prod.yml](../../deploy/docker-compose.prod.yml) y [docker-compose.yml](../../docker-compose.yml)).

![C4 nivel 2: diagrama de contenedores](../imagenes/02-contenedores.png)

| Contenedor | Tecnología | Código |
|---|---|---|
| Frontend Web | React 19, Vite, React Router, Axios | [frontend/](../../frontend/) |
| API Backend | ASP.NET Core, EF Core, JWT, BCrypt, Swagger | [backend/src/](../../backend/src/) |
| Base de datos | PostgreSQL 16 (ver [ADR-003](../adr/ADR-003-postgresql-y-dotnet.md)) | [db/](../../db/) |
| Caché | Redis 7 (ver [ADR-002](../adr/ADR-002-redis-cache.md)) | `Program.cs` |
| Proxy | Caddy 2 | [deploy/Caddyfile](../../deploy/Caddyfile) |
