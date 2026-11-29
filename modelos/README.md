# Modelos del sistema

Modelos de arquitectura, diseño y datos de la plataforma de la Fundación Unión de los Jaguares.
Los diagramas están en formato PNG en [imagenes/](imagenes/) y cada archivo `.md` muestra la imagen
con una breve explicación.

| Carpeta | Modelo | Archivo | Sprint |
|---|---|---|---|
| `c4/` | C4 nivel 1: contexto | [c4/01-contexto.md](c4/01-contexto.md) | Sprint 1 |
| `c4/` | C4 nivel 2: contenedores | [c4/02-contenedores.md](c4/02-contenedores.md) | Sprint 1 |
| `c4/` | C4 nivel 3: componentes del backend | [c4/03-componentes.md](c4/03-componentes.md) | Sprint 1 |
| `adr/` | Decisiones de arquitectura (ADR) | [adr/](adr/) | Sprint 1 y 3 |
| `datos/` | Modelo entidad-relación | [datos/modelo-entidad-relacion.md](datos/modelo-entidad-relacion.md) | Sprint 1 |
| `uml/` | Diagrama de clases del dominio | [uml/clases-dominio.md](uml/clases-dominio.md) | Sprint 2 |
| `uml/` | Secuencia 1: inscripción a curso (venta/cotización) | [uml/secuencia-01-inscripcion.md](uml/secuencia-01-inscripcion.md) | Sprint 2 |
| `uml/` | Secuencia 2: donación en línea y verificación (pago) | [uml/secuencia-02-donacion-pago.md](uml/secuencia-02-donacion-pago.md) | Sprint 2 |
| `uml/` | Secuencia 3: exportación de reporte | [uml/secuencia-03-reporte.md](uml/secuencia-03-reporte.md) | Sprint 2 |
| raíz | Matriz de trazabilidad (RF, Jira y código) | [trazabilidad.md](trazabilidad.md) | Todos |

## Relación con los documentos

- Documento 2, SRS ([docs/](../docs/)): requisitos RF-01 a RF-10 y RNF-01 a RNF-05.
- Documento 3, Arquitectura C4 ([docs/](../docs/)): versión narrativa de los diagramas de `c4/` y de los ADR 001 y 002.
- Jira, proyecto `JAG` (https://ucb-team-chuby.atlassian.net/browse/JAG): historias FUJ-101 a FUJ-127.

## Cómo modificar un diagrama

Las imágenes se generan desde los archivos Mermaid de [fuentes/](fuentes/). Para cambiar un diagrama
se edita su `.mmd` y se vuelve a generar la imagen:

```powershell
npx -p @mermaid-js/mermaid-cli mmdc -i modelos/fuentes/clases-dominio.mmd -o modelos/imagenes/clases-dominio.png -b white -s 2
```

También se puede pegar el `.mmd` en https://mermaid.live y exportar el PNG desde ahí.
